import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tts_provider_setting.dart';
import '../models/tts_state.dart';
import '../models/tts_voice.dart';
import '../providers/tts_factory.dart';

final currentTtsTypeProvider = StateProvider<TtsProviderType>((ref) {
  return TtsProviderType.openai;
});

final currentTtsSettingProvider = StateNotifierProvider<TtsSettingNotifier, TtsProviderSetting>(
  (ref) {
    final type = ref.watch(currentTtsTypeProvider);
    return TtsSettingNotifier(TtsFactory.defaultSetting(type));
  },
);

class TtsSettingNotifier extends StateNotifier<TtsProviderSetting> {
  TtsSettingNotifier(super.state);

  void updateWith({
    String? apiKey,
    String? apiUrl,
    String? defaultVoice,
    String? format,
    double? speed,
    bool? isEnabled,
    Map<String, dynamic>? extraParams,
  }) {
    state = state.copyWith(
      apiKey: apiKey ?? state.apiKey,
      apiUrl: apiUrl ?? state.apiUrl,
      defaultVoice: defaultVoice ?? state.defaultVoice,
      format: format ?? state.format,
      speed: speed ?? state.speed,
      isEnabled: isEnabled ?? state.isEnabled,
      extraParams: extraParams ?? state.extraParams,
    );
  }
}

final voicesProvider = FutureProvider<List<TtsVoice>>((ref) async {
  final type = ref.watch(currentTtsTypeProvider);
  final setting = ref.watch(currentTtsSettingProvider);
  final provider = TtsFactory.create(type);
  return provider.getVoices(setting);
});

final selectedVoiceProvider = StateProvider<TtsVoice?>((ref) => null);

final ttsStateProvider = StateNotifierProvider<TtsStateNotifier, TtsState>(
  (ref) => TtsStateNotifier(),
);

class TtsStateNotifier extends StateNotifier<TtsState> {
  TtsStateNotifier() : super(const TtsState());

  void startLoading({
    required String text,
    required TtsVoice voice,
    required List<String> chunkQueue,
  }) {
    state = state.copyWith(
      playbackState: TtsPlaybackState.loading,
      currentText: text,
      currentVoice: voice,
      position: Duration.zero,
      duration: null,
      error: null,
      chunkQueue: chunkQueue,
      currentChunkIndex: 0,
    );
  }

  void setPlaying() {
    state = state.copyWith(
      playbackState: TtsPlaybackState.playing,
      error: null,
    );
  }

  void setPaused() {
    state = state.copyWith(
      playbackState: TtsPlaybackState.paused,
    );
  }

  void stop() {
    state = const TtsState();
  }

  void setError(String error) {
    state = state.copyWith(
      playbackState: TtsPlaybackState.error,
      error: error,
    );
  }

  void updatePosition(Duration pos) {
    state = state.copyWith(position: pos);
  }

  void updateDuration(Duration dur) {
    state = state.copyWith(duration: dur);
  }

  void updateVolume(double vol) {
    state = state.copyWith(volume: vol);
  }

  void updateRate(double rate) {
    state = state.copyWith(rate: rate);
  }

  void nextChunk() {
    state = state.copyWith(
      currentChunkIndex: state.currentChunkIndex + 1,
      position: Duration.zero,
      duration: null,
    );
  }
}

final testTextProvider = StateProvider<String>((ref) =>
    'Hello! This is a test of the text-to-speech system. You should hear this message spoken aloud.');

final isTestingConnectionProvider = StateProvider<bool>((ref) => false);
