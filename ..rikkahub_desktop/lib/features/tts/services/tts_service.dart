import '../models/tts_provider_setting.dart';
import '../models/tts_voice.dart';

abstract class TtsProvider {
  String get name;
  String get identifier;

  Future<List<TtsVoice>> getVoices(TtsProviderSetting setting);

  Future<TtsResult> synthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  );

  Stream<List<int>> streamSynthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async* {
    final result = await synthesize(text, voice, setting);
    yield result.audioBytes;
  }

  Future<bool> testConnection(TtsProviderSetting setting);

  bool get supportsStreaming => false;
}
