import '../models/tts_provider_setting.dart';
import 'openai_tts.dart';
import 'google_tts.dart';
import 'system_tts.dart';
import '../services/tts_service.dart';

class TtsFactory {
  static TtsProvider create(TtsProviderType type) {
    switch (type) {
      case TtsProviderType.openai:
        return OpenAiTtsProvider();
      case TtsProviderType.google:
        return GoogleTtsProvider();
      case TtsProviderType.system:
        return SystemTtsProvider();
    }
  }

  static TtsProvider createFromSetting(TtsProviderSetting setting) {
    return create(setting.providerType);
  }

  static List<TtsProviderType> get allTypes => TtsProviderType.values;

  static String displayName(TtsProviderType type) {
    switch (type) {
      case TtsProviderType.openai:
        return 'OpenAI TTS';
      case TtsProviderType.google:
        return 'Google Cloud TTS';
      case TtsProviderType.system:
        return 'System TTS';
    }
  }

  static String description(TtsProviderType type) {
    switch (type) {
      case TtsProviderType.openai:
        return 'High-quality neural voices via OpenAI API';
      case TtsProviderType.google:
        return 'Google Cloud Text-to-Speech with WaveNet/Studio voices';
      case TtsProviderType.system:
        return 'Use your operating system\'s built-in TTS engine';
    }
  }

  static bool requiresApiKey(TtsProviderType type) {
    return type != TtsProviderType.system;
  }

  static TtsProviderSetting defaultSetting(TtsProviderType type) {
    switch (type) {
      case TtsProviderType.openai:
        return TtsProviderSetting.openai();
      case TtsProviderType.google:
        return TtsProviderSetting.google();
      case TtsProviderType.system:
        return TtsProviderSetting.system();
    }
  }
}
