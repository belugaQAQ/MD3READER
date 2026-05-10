import 'package:freezed_annotation/freezed_annotation.dart';
import 'tts_voice.dart';

part 'tts_state.freezed.dart';

enum TtsPlaybackState { idle, loading, playing, paused, error }

@freezed
class TtsState with _$TtsState {
  const factory TtsState({
    @Default(TtsPlaybackState.idle) TtsPlaybackState playbackState,
    String? currentText,
    TtsVoice? currentVoice,
    Duration? duration,
    Duration? position,
    @Default(1.0) double volume,
    @Default(1.0) double rate,
    String? error,
    @Default([]) List<String> chunkQueue,
    @Default(0) int currentChunkIndex,
    @Default(false) bool isStreaming,
  }) = _TtsState;
}

extension TtsStateX on TtsState {
  bool get canPlay => playbackState == TtsPlaybackState.idle ||
      playbackState == TtsPlaybackState.paused ||
      playbackState == TtsPlaybackState.error;

  bool get canPause => playbackState == TtsPlaybackState.playing;

  bool get canStop => playbackState == TtsPlaybackState.playing ||
      playbackState == TtsPlaybackState.paused ||
      playbackState == TtsPlaybackState.loading;

  double get progress => (duration != null && duration!.inMilliseconds > 0)
      ? (position?.inMilliseconds ?? 0) / duration!.inMilliseconds
      : 0.0;
}
