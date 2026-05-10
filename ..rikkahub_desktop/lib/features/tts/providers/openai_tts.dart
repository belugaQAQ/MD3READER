import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/utils/logger.dart' as app_logger;
import '../services/tts_service.dart';
import '../models/tts_provider_setting.dart';
import '../models/tts_voice.dart';

class OpenAiTtsProvider implements TtsProvider {
  @override
  String get name => 'OpenAI TTS';

  @override
  String get identifier => 'openai';

  static const List<TtsVoice> _builtInVoices = [
    TtsVoice(id: 'alloy', name: 'Alloy', gender: VoiceGender.neutral),
    TtsVoice(id: 'echo', name: 'Echo', gender: VoiceGender.male),
    TtsVoice(id: 'fable', name: 'Fable', gender: VoiceGender.neutral),
    TtsVoice(id: 'onyx', name: 'Onyx', gender: VoiceGender.male),
    TtsVoice(id: 'nova', name: 'Nova', gender: VoiceGender.female),
    TtsVoice(id: 'shimmer', name: 'Shimmer', gender: VoiceGender.female),
  ];

  static const List<String> _supportedFormats = ['mp3', 'opus', 'aac', 'flac', 'wav', 'pcm'];

  Dio _buildDio(TtsProviderSetting setting) {
    return Dio(BaseOptions(
      baseUrl: setting.apiUrl.replaceAll(RegExp(r'/+$'), ''),
      headers: {
        'Authorization': 'Bearer ${setting.apiKey}',
        'Content-Type': 'application/json',
      },
      responseType: ResponseType.bytes,
      receiveTimeout: const Duration(seconds: 30),
    ));
  }

  @override
  Future<List<TtsVoice>> getVoices(TtsProviderSetting setting) async {
    return _builtInVoices;
  }

  @override
  Future<TtsResult> synthesize(
    String text,
    TtsVoice voice,
    TtsProviderSetting setting,
  ) async {
    final dio = _buildDio(setting);
    final format = _supportedFormats.contains(setting.format)
        ? setting.format
        : 'mp3';

    try {
      final response = await dio.post<List<int>>(
        '/audio/speech',
        data: {
          'model': 'tts-1',
          'input': text,
          'voice': voice.id,
          'response_format': format,
          'speed': setting.speed,
        },
      );

      if (response.data == null || response.data!.isEmpty) {
        throw Exception('Empty audio response from OpenAI TTS');
      }

      return TtsResult(
        audioBytes: response.data!,
        format: format,
      );
    } on DioException catch (e) {
      app_logger.Logger.error('OpenAI TTS synthesis failed', error: e);
      throw Exception('OpenAI TTS Error: ${_extractError(e)}');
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
      await dio.post('/audio/speech', data: {
        'model': 'tts-1',
        'input': 'test',
        'voice': 'alloy',
        'response_format': 'mp3',
      });
      return true;
    } catch (e) {
      app_logger.Logger.error('OpenAI TTS connection test failed', error: e);
      return false;
    }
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
