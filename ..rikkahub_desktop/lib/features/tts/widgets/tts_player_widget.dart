import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tts_state.dart';
import '../models/tts_voice.dart';
import '../models/tts_provider_setting.dart';
import '../services/audio_player_service.dart';
import '../services/text_chunker.dart';
import '../providers/tts_factory.dart';
import '../providers/tts_provider.dart';

class TtsPlayerWidget extends ConsumerStatefulWidget {
  final String text;
  final TtsProviderSetting setting;
  final TtsVoice? initialVoice;
  final ValueChanged<TtsState>? onStateChanged;
  final double? width;

  const TtsPlayerWidget({
    super.key,
    required this.text,
    required this.setting,
    this.initialVoice,
    this.onStateChanged,
    this.width,
  });

  @override
  ConsumerState<TtsPlayerWidget> createState() => _TtsPlayerWidgetState();
}

class _TtsPlayerWidgetState extends ConsumerState<TtsPlayerWidget> {
  late final AudioPlayerService _audioPlayer;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  StreamSubscription<PlayerState>? _stateSub;
  Timer? _chunkTimer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayerService();
    _initAudioListeners();
  }

  void _initAudioListeners() {
    _positionSub = _audioPlayer.onPositionChanged.listen((pos) {
      if (!mounted) return;
      ref.read(ttsStateProvider.notifier).updatePosition(pos);
    });

    _durationSub = _audioPlayer.onDurationChanged.listen((dur) {
      if (!mounted) return;
      ref.read(ttsStateProvider.notifier).updateDuration(dur);
    });

    _stateSub = _audioPlayer.onPlayerStateChanged.listen((playerState) {
      if (!mounted) return;
      if (playerState == PlayerState.completed) {
        _onChunkComplete();
      }
    });
  }

  Future<void> _play() async {
    final state = ref.read(ttsStateProvider);
    if (!state.canPlay) return;

    final notifier = ref.read(ttsStateProvider.notifier);

    if (state.playbackState == TtsPlaybackState.paused) {
      await _audioPlayer.resume();
      notifier.setPlaying();
      return;
    }

    final voice = widget.initialVoice ??
        ref.read(selectedVoiceProvider) ??
        const TtsVoice(id: 'alloy', name: 'Alloy');

    final chunks = TextChunker.chunk(widget.text);

    notifier.startLoading(text: widget.text, voice: voice, chunkQueue: chunks);

    await _playNextChunk();
  }

  Future<void> _playNextChunk() async {
    final state = ref.read(ttsStateProvider);
    final notifier = ref.read(ttsStateProvider.notifier);

    if (state.currentChunkIndex >= state.chunkQueue.length) {
      await _stop();
      return;
    }

    final textToSpeak =
        state.chunkQueue[state.currentChunkIndex];

    try {
      final provider = TtsFactory.createFromSetting(widget.setting);
      final result = await provider.synthesize(
        textToSpeak,
        state.currentVoice!,
        widget.setting.copyWith(speed: state.rate),
      );

      if (!mounted) return;

      if (result.isFile && result.filePath != null) {
        await _audioPlayer.playFromFile(
          result.filePath!,
          volume: state.volume,
        );
      } else {
        await _audioPlayer.playFromBytes(
          result.audioBytes,
          volume: state.volume,
        );
      }

      notifier.setPlaying();
    } catch (e) {
      if (!mounted) return;
      notifier.setError(e.toString());
    }
  }

  void _onChunkComplete() {
    final state = ref.read(ttsStateProvider);
    final notifier = ref.read(ttsStateProvider.notifier);

    if (state.currentChunkIndex + 1 >= state.chunkQueue.length) {
      _stop();
      return;
    }

    notifier.nextChunk();

    _chunkTimer?.cancel();
    _chunkTimer = Timer(const Duration(milliseconds: 100), () {
      _playNextChunk();
    });
  }

  Future<void> _pause() async {
    await _audioPlayer.pause();
    ref.read(ttsStateProvider.notifier).setPaused();
  }

  Future<void> _stop() async {
    _chunkTimer?.cancel();
    await _audioPlayer.stop();
    ref.read(ttsStateProvider.notifier).stop();
  }

  Future<void> _seek(double value) async {
    final state = ref.read(ttsStateProvider);
    if (state.duration == null) return;
    final newPosition = Duration(
      milliseconds: (value * state.duration!.inMilliseconds).round(),
    );
    await _audioPlayer.seek(newPosition);
  }

  Future<void> _setVolume(double value) async {
    await _audioPlayer.setVolume(value);
    ref.read(ttsStateProvider.notifier).updateVolume(value);
  }

  void _setRate(double value) {
    ref.read(ttsStateProvider.notifier).updateRate(value);
    final state = ref.read(ttsStateProvider);
    if (state.playbackState == TtsPlaybackState.playing ||
        state.playbackState == TtsPlaybackState.paused) {
      _stop();
      _play();
    }
  }

  String _formatDuration(Duration? d) {
    if (d == null) return '0:00';
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final ttsState = ref.watch(ttsStateProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: widget.width,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _buildPlayButton(ttsState, colorScheme),
              const SizedBox(width: 8),
              Expanded(child: _buildProgressBar(ttsState, colorScheme)),
              const SizedBox(width: 8),
              Text(
                '${_formatDuration(ttsState.position)} / ${_formatDuration(ttsState.duration)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.volume_up, size: 18, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                  ),
                  child: Slider(
                    value: ttsState.volume,
                    min: 0.0,
                    max: 1.0,
                    onChanged: _setVolume,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.speed, size: 18, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              SizedBox(
                width: 80,
                child: DropdownButton<double>(
                  value: ttsState.rate,
                  isExpanded: true,
                  underline: const SizedBox.shrink(),
                  items: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0].map((rate) {
                    return DropdownMenuItem<double>(
                      value: rate,
                      child: Text('${rate}x', style: theme.textTheme.bodySmall),
                    );
                  }).toList(),
                  onChanged: (v) => v != null ? _setRate(v) : null,
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                icon: Icon(Icons.stop_rounded, size: 20),
                tooltip: 'Stop',
                onPressed: ttsState.canStop ? () => _stop() : null,
                color: colorScheme.onSurfaceVariant,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
          if (ttsState.error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                ttsState.error!,
                style: TextStyle(color: colorScheme.error, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlayButton(TtsState state, ColorScheme colorScheme) {
    IconData icon;
    Color? color;

    switch (state.playbackState) {
      case TtsPlaybackState.idle:
      case TtsPlaybackState.error:
        icon = Icons.play_arrow_rounded;
        color = colorScheme.primary;
        break;
      case TtsPlaybackState.loading:
        icon = Icons.hourglass_empty_rounded;
        color = colorScheme.onSurfaceVariant;
        break;
      case TtsPlaybackState.playing:
        icon = Icons.pause_rounded;
        color = colorScheme.primary;
        break;
      case TtsPlaybackState.paused:
        icon = Icons.play_arrow_rounded;
        color = colorScheme.primary;
        break;
    }

    return FloatingActionButton.small(
      heroTag: null,
      backgroundColor: state.playbackState == TtsPlaybackState.loading
          ? colorScheme.surfaceContainerHighest
          : colorScheme.primaryContainer,
      foregroundColor: colorScheme.onPrimaryContainer,
      elevation: 0,
      onPressed: () {
        if (state.canPause) {
          _pause();
        } else if (state.canPlay) {
          _play();
        }
      },
      child: state.playbackState == TtsPlaybackState.loading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colorScheme.primary,
              ),
            )
          : Icon(icon, size: 24),
    );
  }

  Widget _buildProgressBar(TtsState state, ColorScheme colorScheme) {
    return SliderTheme(
      data: SliderThemeData(
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
        activeTrackColor: colorScheme.primary,
        inactiveTrackColor: colorScheme.surfaceContainerHigh,
        thumbColor: colorScheme.primary,
        overlayColor: colorScheme.primary.withOpacity(0.12),
      ),
      child: Slider(
        value: state.progress.clamp(0.0, 1.0),
        onChanged: state.duration != null ? _seek : null,
      ),
    );
  }

  @override
  void dispose() {
    _chunkTimer?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _stateSub?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}
