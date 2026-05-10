import 'package:freezed_annotation/freezed_annotation.dart';

part 'tts_provider_setting.freezed.dart';
part 'tts_provider_setting.g.dart';

enum TtsProviderType { openai, google, system }

@freezed
class TtsProviderSetting with _$TtsProviderSetting {
  const factory TtsProviderSetting({
    required String id,
    required String name,
    required TtsProviderType providerType,
    @Default('') String apiKey,
    @Default('') String apiUrl,
    @Default('alloy') String defaultVoice,
    @Default('mp3') String format,
    @Default(1.0) double speed,
    @Default(false) bool isEnabled,
    Map<String, dynamic>? extraParams,
  }) = _TtsProviderSetting;

  factory TtsProviderSetting.fromJson(Map<String, dynamic> json) =>
      _$TtsProviderSettingFromJson(json);

  factory TtsProviderSetting.openai({
    String? apiKey,
    String? apiUrl,
    String defaultVoice = 'alloy',
    String format = 'mp3',
    double speed = 1.0,
  }) {
    return TtsProviderSetting(
      id: 'tts_openai',
      name: 'OpenAI TTS',
      providerType: TtsProviderType.openai,
      apiKey: apiKey ?? '',
      apiUrl: apiUrl ?? 'https://api.openai.com/v1',
      defaultVoice: defaultVoice,
      format: format,
      speed: speed,
      isEnabled: true,
    );
  }

  factory TtsProviderSetting.google({
    String? apiKey,
    String? apiUrl,
    String defaultVoice = 'en-US-Standard-A',
    double speed = 1.0,
  }) {
    return TtsProviderSetting(
      id: 'tts_google',
      name: 'Google TTS',
      providerType: TtsProviderType.google,
      apiKey: apiKey ?? '',
      apiUrl: apiUrl ?? 'https://texttospeech.googleapis.com/v1',
      defaultVoice: defaultVoice,
      format: 'mp3',
      speed: speed,
      isEnabled: true,
    );
  }

  factory TtsProviderSetting.system({
    String defaultVoice = 'default',
    double speed = 1.0,
  }) {
    return TtsProviderSetting(
      id: 'tts_system',
      name: 'System TTS',
      providerType: TtsProviderType.system,
      defaultVoice: defaultVoice,
      format: '',
      speed: speed,
      isEnabled: true,
    );
  }
}
