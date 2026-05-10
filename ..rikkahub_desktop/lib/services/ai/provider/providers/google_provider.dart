import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/logger.dart' as app_logger;
import '../../models/ai_models.dart';
import '../../models/message_chunk.dart';
import '../../models/provider_setting.dart';
import '../../models/text_generation_params.dart';
import '../ai_provider.dart';

class GoogleProvider extends AiProvider {
  @override
  String get providerType => 'google';

  @override
  String get displayName => 'Google Gemini';

  static const List<ModelInfo> _knownModels = [
    ModelInfo(id: 'gemini-2.5-pro', name: 'Gemini 2.5 Pro', contextLength: 1048576, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gemini-2.5-flash', name: 'Gemini 2.5 Flash', contextLength: 1048576, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gemini-2.0-flash', name: 'Gemini 2.0 Flash', contextLength: 1048576, capabilities: ['vision', 'tool_use', 'thinking']),
    ModelInfo(id: 'gemini-2.0-flash-lite', name: 'Gemini 2.0 Flash Lite', contextLength: 1048576, capabilities: ['vision']),
    ModelInfo(id: 'gemini-1.5-pro', name: 'Gemini 1.5 Pro', contextLength: 2097152, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gemini-1.5-flash', name: 'Gemini 1.5 Flash', contextLength: 1048576, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gemini-1.5-flash-8b', name: 'Gemini 1.5 Flash 8B', contextLength: 1048576, capabilities: ['vision']),
  ];

  @override
  Future<List<ModelInfo>> listModels(ProviderSetting setting) async {
    try {
      final dio = _buildDio(setting);
      final apiKey = setting.currentKey;
      final response = await dio.get('/v1beta/models?key=$apiKey');
      final data = response.data;
      if (data is Map<String, dynamic> && data['models'] is List) {
        return (data['models'] as List)
            .where((m) => (m['supportedGenerationMethods'] as List?)?.contains('generateContent') ?? false)
            .map((e) => ModelInfo(
              id: e['name']?.toString().replaceFirst('models/', '') ?? '',
              name: e['displayName'] ?? e['name'] ?? '',
              contextLength: e['inputTokenLimit'],
            )).toList();
      }
      return _knownModels;
    } catch (e) {
      app_logger.Logger.warning('Failed to fetch Gemini models, using defaults', error: e);
      return _knownModels;
    }
  }

  @override
  Stream<MessageChunk> streamText(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) async* {
    final effectiveParams = params ?? const TextGenerationParams();
    final dio = _buildDio(setting);
    final modelId = effectiveParams.contextSize == null ? 'gemini-2.5-flash' : null;
    final body = _buildGenerateContentBody(messages, effectiveParams);
    final apiKey = setting.currentKey;

    try {
      final url = '/v1beta/models/$modelId:streamGenerateContent?alt=sse&key=$apiKey';

      final response = await dio.post<ResponseBody>(
        url,
        data: body,
        options: Options(
          responseType: ResponseType.stream,
          headers: {'Accept': 'text/event-stream'},
        ),
      );

      final rawStream = response.data?.stream;
      if (rawStream == null) {
        yield MessageChunk(error: 'No response stream received', isFinished: true);
        return;
      }

      final lines = rawStream
          .map((chunk) => String.fromCharCodes(chunk))
          .transform(const LineSplitter());

      await for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || !trimmed.startsWith('data:')) continue;

        final payload = trimmed.substring(5).trim();
        try {
          final json = jsonDecode(payload) as Map<String, dynamic>;
          yield _parseGeminiSSEChunk(json);
        } catch (_) {
          continue;
        }
      }

      yield MessageChunk(isFinished: true);
    } on DioException catch (e) {
      yield MessageChunk(error: _extractErrorMessage(e), isFinished: true);
    } catch (e) {
      yield MessageChunk(error: 'Unexpected error: ${e.toString()}', isFinished: true);
    }
  }

  @override
  Future<UIMessage> generateText(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) async {
    final effectiveParams = params ?? const TextGenerationParams();
    final dio = _buildDio(setting);
    final modelId = effectiveParams.contextSize == null ? 'gemini-2.5-flash' : null;
    final body = _buildGenerateContentBody(messages, effectiveParams);
    final apiKey = setting.currentKey;

    try {
      final response = await dio.post(
        '/v1beta/models/$modelId:generateContent?key=$apiKey',
        data: body,
      );
      final data = response.data;

      final candidates = data['candidates'] as List?;
      final candidate = candidates?.firstOrNull as Map<String, dynamic>?;
      final content = candidate?['content'] as Map<String, dynamic>?;

      final parts = <UIMessagePart>[];
      final contentParts = content?['parts'] as List?;
      if (contentParts != null) {
        for (final part in contentParts) {
          if (part['text'] != null) {
            parts.add(UIMessagePart.text(content: part['text']));
          }
          if (part['functionCall'] != null) {
            final fc = part['functionCall'];
            parts.add(UIMessagePart.tool(
              id: fc['name'] ?? '',
              name: fc['name'] ?? '',
              input: fc['args'] is Map ? fc['args'] : <String, dynamic>{},
            ));
          }
        }
      }

      TokenUsage? tokenUsage;
      final usageMetadata = data['usageMetadata'];
      if (usageMetadata != null) {
        tokenUsage = TokenUsage(
          promptTokens: usageMetadata['promptTokenCount'],
          completionTokens: usageMetadata['candidatesTokenCount'],
          totalTokens: usageMetadata['totalTokenCount'],
        );
      }

      return UIMessage(
        id: const Uuid().v4(),
        role: MessageRole.assistant,
        parts: parts.isNotEmpty ? parts : [UIMessagePart.text(content: '')],
        createdAt: DateTime.now(),
        modelId: modelId,
        usage: tokenUsage,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<bool> testConnection(ProviderSetting setting) async {
    try {
      final dio = _buildDio(setting);
      final apiKey = setting.currentKey;
      await dio.get('/v1beta/models?key=$apiKey');
      return true;
    } catch (e) {
      app_logger.Logger.error('Gemini connection test failed', error: e);
      return false;
    }
  }

  MessageChunk _parseGeminiSSEChunk(Map<String, dynamic> json) {
    final candidates = json['candidates'] as List?;
    final candidate = candidates?.firstOrNull as Map<String, dynamic>?;
    final content = candidate?['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List?;

    String? textDelta;
    String? reasoningDelta;
    UIMessagePart? toolPart;

    if (parts != null && parts.isNotEmpty) {
      for (final part in parts) {
        if (part['text'] != null) {
          textDelta = part['text'] as String;
        }
        if (part['thought'] != null || part['thinking'] != null) {
          reasoningDelta = part['thought'] ?? part['thinking'] as String?;
        }
        if (part['functionCall'] != null) {
          final fc = part['functionCall'];
          toolPart = UIMessagePart.tool(
            id: fc['name'] ?? '',
            name: fc['name'] ?? '',
            input: fc['args'] is Map ? fc['args'] : <String, dynamic>{},
          );
        }
      }
    }

    TokenUsage? tokenUsage;
    final usageMetadata = json['usageMetadata'];
    if (usageMetadata != null) {
      tokenUsage = TokenUsage(
        promptTokens: usageMetadata['promptTokenCount'],
        completionTokens: usageMetadata['candidatesTokenCount'],
        totalTokens: usageMetadata['totalTokenCount'],
      );
    }

    return MessageChunk(
      delta: textDelta,
      reasoningDelta: reasoningDelta,
      toolCallId: toolPart is ToolPart ? toolPart.id : null,
      toolCallName: toolPart is ToolPart ? toolPart.name : null,
      toolCallInput: toolPart is ToolPart ? toolPart.input : null,
      isFinished: candidate?['finishReason'] != null,
      tokenUsage: tokenUsage,
      modelId: json['modelVersion'],
    );
  }

  Map<String, dynamic> _buildGenerateContentBody(
    List<UIMessage> messages,
    TextGenerationParams params,
  ) {
    final contents = <Map<String, dynamic>>[];
    String? systemInstruction;

    for (final msg in messages) {
      if (msg.role == MessageRole.system) {
        systemInstruction ??= '';
        final text = _extractText(msg);
        systemInstruction = (systemInstruction.isEmpty ? '' : '$systemInstruction\n') + text;
        continue;
      }

      final role = msg.role == MessageRole.assistant ? 'model' : 'user';
      contents.add({
        'role': role,
        'parts': _convertPartsToGeminiParts(msg.parts),
      });
    }

    final generationConfig = <String, dynamic>{
      if (params.temperature != null) 'temperature': params.temperature,
      if (params.topP != null) 'topP': params.topP,
      if (params.maxTokens != null) 'maxOutputTokens': params.maxTokens,
      if (params.stopSequences != null && params.stopSequences!.isNotEmpty)
        'stopSequences': params.stopSequences,
    };

    final body = <String, dynamic>{
      'contents': contents,
      if (generationConfig.isNotEmpty) 'generationConfig': generationConfig,
      if (systemInstruction != null)
        'systemInstruction': {'parts': [{'text': systemInstruction}]},
    };

    return body;
  }

  List<Map<String, dynamic>> _convertPartsToGeminiParts(List<UIMessagePart> parts) {
    return parts.map((part) {
      if (part is TextPart) {
        return {'text': part.content};
      } else if (part is ImagePart) {
        if (part.base64 != null) {
          return {
            'inlineData': {
              'mimeType': part.mimeType ?? 'image/png',
              'data': part.base64,
            },
          };
        } else {
          return {
            'fileData': {
              'fileUri': part.url,
              'mimeType': part.mimeType ?? 'image/jpeg',
            },
          };
        }
      } else if (part is DocumentPart) {
        return {'text': '[Document: ${part.fileName}]\n${part.content}'};
      } else if (part is ToolPart) {
        return {
          'functionResponse': {
            'name': part.name,
            'response': {'result': part.output ?? jsonEncode(part.input)},
          },
        };
      } else if (part is ReasoningPart) {
        return {'text': part.text};
      } else {
        return {'text': ''};
      }
    }).toList();
  }

  String _extractText(UIMessage msg) {
    return msg.parts.whereType<TextPart>().map((p) => p.content).join('\n');
  }

  Dio _buildDio(ProviderSetting setting) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    for (final header in setting.customHeaders) {
      headers[header.name] = header.value;
    }

    return Dio(BaseOptions(
      baseUrl: setting.apiUrl.endsWith('/') ? setting.apiUrl.replaceAll(RegExp(r'/+$'), '') : setting.apiUrl,
      connectTimeout: setting.connectTimeout,
      receiveTimeout: setting.receiveTimeout,
      headers: headers,
    ));
  }

  String _extractErrorMessage(DioException e) {
    if (e.response?.data is Map<String, dynamic>) {
      final errData = e.response!.data as Map<String, dynamic>;
      return errData['error']?['message'] ?? e.message ?? 'Unknown API error';
    }
    return e.message ?? 'Network error';
  }

  Exception _handleDioError(DioException e) {
    final msg = _extractErrorMessage(e);
    return Exception('Gemini API Error: $msg');
  }
}
