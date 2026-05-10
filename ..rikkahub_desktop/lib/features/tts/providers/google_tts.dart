import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/utils/logger.dart' as app_logger;
import '../services/tts_service.dart';
import '../models/tts_provider_setting.dart';
import '../models/tts_voice.dart';

class GoogleTtsProvider implements TtsProvider {
  @override
  String get name => 'Google Cloud TTS';

  @override
  String get identifier => 'google';

  static const Map<String, List<TtsVoice>> _voicesByLanguage = {
    'en-US': [
      TtsVoice(id: 'en-US-Standard-A', name: 'Standard A', language: VoiceLanguage.enUS, gender: VoiceGender.female),
      TtsVoice(id: 'en-US-Standard-B', name: 'Standard B', language: VoiceLanguage.enUS, gender: VoiceGender.male),
      TtsVoice(id: 'en-US-Standard-C', name: 'Standard C', language: VoiceLanguage.enUS, gender: VoiceGender.female),
      TtsVoice(id: 'en-US-Standard-D', name: 'Standard D', language: VoiceLanguage.enUS, gender: VoiceGender.male),
      TtsVoice(id: 'en-US-Standard-E', name: 'Standard E', language: VoiceLanguage.enUS, gender: VoiceGender.female),
      TtsVoice(id: 'en-US-Wavenet-A', name: 'Wavenet A', language: VoiceLanguage.enUS, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'en-US-Wavenet-B', name: 'Wavenet B', language: VoiceLanguage.enUS, gender: VoiceGender.male, isNeural: true),
      TtsVoice(id: 'en-US-Wavenet-C', name: 'Wavenet C', language: VoiceLanguage.enUS, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'en-US-Wavenet-D', name: 'Wavenet D', language: VoiceLanguage.enUS, gender: VoiceGender.male, isNeural: true),
      TtsVoice(id: 'en-US-Journey-D', name: 'Journey D', language: VoiceLanguage.enUS, gender: VoiceGender.male, isNeural: true),
      TtsVoice(id: 'en-US-Journey-O', name: 'Journey O', language: VoiceLanguage.enUS, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'en-US-Polyglot-1', name: 'Polyglot 1', language: VoiceLanguage.enUS, gender: VoiceGender.neutral, isNeural: true),
    ],
    'zh-CN': [
      TtsVoice(id: 'zh-CN-Standard-A', name: '标准 A', language: VoiceLanguage.zhCN, gender: VoiceGender.female),
      TtsVoice(id: 'zh-CN-Standard-B', name: '标准 B', language: VoiceLanguage.zhCN, gender: VoiceGender.male),
      TtsVoice(id: 'zh-CN-Standard-C', name: '标准 C', language: VoiceLanguage.zhCN, gender: VoiceGender.female),
      TtsVoice(id: 'zh-CN-Standard-D', name: '标准 D', language: VoiceLanguage.zhCN, gender: VoiceGender.male),
      TtsVoice(id: 'zh-CN-Wavenet-A', name: 'Wavenet A', language: VoiceLanguage.zhCN, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'zh-CN-Wavenet-B', name: 'Wavenet B', language: VoiceLanguage.zhCN, gender: VoiceGender.male, isNeural: true),
      TtsVoice(id: 'zh-CN-Studio-A', name: 'Studio A', language: VoiceLanguage.zhCN, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'zh-CN-Studio-B', name: 'Studio B', language: VoiceLanguage.zhCN, gender: VoiceGender.male, isNeural: true),
    ],
    'ja-JP': [
      TtsVoice(id: 'ja-JP-Standard-A', name: '標準 A', language: VoiceLanguage.jaJP, gender: VoiceGender.female),
      TtsVoice(id: 'ja-JP-Standard-B', name: '標準 B', language: VoiceLanguage.jaJP, gender: VoiceGender.male),
      TtsVoice(id: 'ja-JP-Standard-C', name: '標準 C', language: VoiceLanguage.jaJP, gender: VoiceGender.female),
      TtsVoice(id: 'ja-JP-Standard-D', name: '標準 D', language: VoiceLanguage.jaJP, gender: VoiceGender.male),
      TtsVoice(id: 'ja-JP-Wavenet-A', name: 'Wavenet A', language: VoiceLanguage.jaJP, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'ja-JP-Wavenet-B', name: 'Wavenet B', language: VoiceLanguage.jaJP, gender: VoiceGender.male, isNeural: true),
    ],
    'ko-KR': [
      TtsVoice(id: 'ko-KR-Standard-A', name: '표준 A', language: VoiceLanguage.koKR, gender: VoiceGender.female),
      TtsVoice(id: 'ko-KR-Standard-B', name: '표준 B', language: VoiceLanguage.koKR, gender: VoiceGender.male),
      TtsVoice(id: 'ko-KR-Wavenet-A', name: 'Wavenet A', language: VoiceLanguage.koKR, gender: VoiceGender.female, isNeural: true),
      TtsVoice(id: 'ko-KR-Wavenet-B', name: 'Wavenet B', language: VoiceLanguage.koKR, gender: VoiceGender.male, isNeural: true),
    ],
  };

  static const Map<String, String> _formatMap = {
    'mp3': 'MP3',
    'opus': 'OGG_OPUS',
    'aac': 'AAC',
    'flac': 'LINEAR16',
    'wav': 'LINEAR16',
  };

  Dio _buildDio(TtsProviderSetting setting) {
    return Dio(BaseOptions(
      baseUrl: setting.apiUrl.replaceAll(RegExp(r'/+$'), ''),
      queryParameters: {'key': setting.apiKey},
      headers: {'Content-Type': 'application/json'},
      responseType: ResponseType.bytes,
      receiveTimeout: const Duration(seconds: 30),
    ));
  }

  @override
  Future<List<TtsVoice>> getVoices(TtsProviderSetting setting) async {
    try {
      final dio = _buildDio(setting);
      final response = await dio.get('/voices');
      final data = response.data;

      if (data is Map<String, dynamic> && data['voices'] is List) {
        return (data['voices'] as List).map((v) {
          final langCode = v['languageCodes']?.firstOrNull ?? 'en-US';
          return TtsVoice(
            id: v['name'] ?? '',
            name: v['name']?.toString().split('-').last ?? '',
            language: _parseLanguage(langCode),
            gender: _parseSsmlGender(v['ssmlGender']),
            isNeural: v['naturalSampleRateHertz'] != null,
            sampleRateHertz: v['naturalSampleRateHertz'],
            metadata: {'raw': v},
          );
        }).toList();
      }
    } catch (e) {
      app_logger.Logger.warning('Failed to fetch Google TTS voices, using built-in list', error: e);
    }
    return _getAllBuiltInVoices();
  }

  @override
  Future<TtsResult> synthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    final dio = _buildDio(setting);
    final audioFormat = _formatMap[setting.format] ?? 'MP3';

    try {
      final response = await dio.post<List<int>>(
        '/text:synthesize',
        data: {
          'input': {'text': text},
          'voice': {
            'languageCode': voice.language.code,
            'name': voice.id,
          },
          'audioConfig': {
            'audioEncoding': audioFormat,
            'speakingRate': setting.speed,
            'pitch': 0.0,
          },
        },
      );

      if (response.data == null || response.data!.isEmpty) {
        throw Exception('Empty audio response from Google TTS');
      }

      final audioContent = response.data!;

      if (audioFormat == 'MP3') {
        return TtsResult(audioBytes: audioContent, format: 'mp3');
      }

      final base64Data = jsonDecode(String.fromCharCodes(audioContent));
      final decodedAudio = base64Decode(base64Data['audioContent'] as String);

      return TtsResult(
        audioBytes: decodedAudio,
        format: setting.format,
      );
    } on DioException catch (e) {
      app_logger.Logger.error('Google TTS synthesis failed', error: e);
      throw Exception('Google TTS Error: ${_extractError(e)}');
    }
  }

  @override
  Stream<List<int>> streamSynthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async* {
    final result = await synthesize(text, voice, setting);
    yield result.audioBytes;
  }

  @override
  bool get supportsStreaming => false;

  @override
  Future<bool> testConnection(TtsProviderSetting setting) async {
    if (setting.apiKey.isEmpty) return false;
    try {
      final dio = _buildDio(setting);
      await dio.get('/voices');
      return true;
    } catch (e) {
      app_logger.Logger.error('Google TTS connection test failed', error: e);
      return false;
    }
  }

  List<TtsVoice> _getAllBuiltInVoices() =>
      _voicesByLanguage.values.expand((v) => v).toList();

  VoiceLanguage _parseLanguage(String code) {
    for (final lang in VoiceLanguage.values) {
      if (lang.code == code) return lang;
    }
    return VoiceLanguage.enUS;
  }

  VoiceGender _parseSsmlGender(dynamic gender) {
    if (gender == 'MALE') return VoiceGender.male;
    if (gender == 'FEMALE') return VoiceGender.female;
    return VoiceGender.neutral;
  }

  String _extractError(DioException e) {
    if (e.response?.data != null) {
      try {
        final data = e.response!.data;
        if (data is Uint8List) {
          final json = jsonDecode(String.fromCharCodes(data));
          return (json['error']?['message'] ?? e.message).toString();
        }
      } catch (_) {}
    }
    return e.message ?? 'Unknown error';
  }
}
