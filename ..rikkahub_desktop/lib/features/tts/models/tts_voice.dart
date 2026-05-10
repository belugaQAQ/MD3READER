import 'package:freezed_annotation/freezed_annotation.dart';

part 'tts_voice.freezed.dart';
part 'tts_voice.g.dart';

enum VoiceGender { male, female, neutral }

enum VoiceLanguage {
  enUS('en-US', 'English (US)'),
  enGB('en-GB', 'English (UK)'),
  zhCN('zh-CN', 'Chinese (Simplified)'),
  zhTW('zh-TW', 'Chinese (Traditional)'),
  jaJP('ja-JP', 'Japanese'),
  koKR('ko-KR', 'Korean'),
  deDE('de-DE', 'German'),
  frFR('fr-FR', 'French'),
  esES('es-ES', 'Spanish'),
  ptBR('pt-BR', 'Portuguese'),
  ruRU('ru-RU', 'Russian');

  const VoiceLanguage(this.code, this.displayName);
  final String code;
  final String displayName;
}

@freezed
class TtsVoice with _$TtsVoice {
  const factory TtsVoice({
    required String id,
    required String name,
    @Default(VoiceLanguage.enUS) VoiceLanguage language,
    @Default(VoiceGender.neutral) VoiceGender gender,
    String? previewUrl,
    @Default(false) bool isNeural,
    @Default(0) int sampleRateHertz,
    List<String>? supportedFormats,
    Map<String, dynamic>? metadata,
  }) = _TtsVoice;

  factory TtsVoice.fromJson(Map<String, dynamic> json) =>
      _$TtsVoiceFromJson(json);
}

class TtsResult {
  final List<int> audioBytes;
  final String? filePath;
  final String format;
  final Duration? duration;

  const TtsResult({
    required this.audioBytes,
    this.filePath,
    this.format = 'mp3',
    this.duration,
  });

  bool get isFile => filePath != null && filePath!.isNotEmpty;
}
