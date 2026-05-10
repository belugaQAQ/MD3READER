import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/logger.dart' as app_logger;
import '../../models/ai_models.dart';
import '../../models/message_chunk.dart';
import '../../../../data/models/provider_setting.dart' as db;
import '../../models/text_generation_params.dart';
import '../ai_provider.dart';

class OpenAIProvider extends AiProvider {
  @override
  String get providerType => 'openai';

  @override
  String get displayName => 'OpenAI Compatible';

  static const List<ModelInfo> _knownModels = [
    ModelInfo(id: 'gpt-4o', name: 'GPT-4o', contextLength: 128000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gpt-4o-mini', name: 'GPT-4o Mini', contextLength: 128000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gpt-4-turbo', name: 'GPT-4 Turbo', contextLength: 128000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'gpt-4', name: 'GPT-4', contextLength: 8192, capabilities: ['tool_use']),
    ModelInfo(id: 'gpt-3.5-turbo', name: 'GPT-3.5 Turbo', contextLength: 16385, capabilities: ['tool_use']),
    ModelInfo(id: 'o1', name: 'o1', contextLength: 200000, capabilities: ['thinking']),
    ModelInfo(id: 'o1-mini', name: 'o1 Mini', contextLength: 128000, capabilities: ['thinking']),
    ModelInfo(id: 'o3-mini', name: 'o3 Mini', contextLength: 200000, capabilities: ['thinking']),
  ];

  @override
  Future<List<ModelInfo>> listModels(dynamic setting) async {
    try {
      final dio = _buildDio(setting as db.ProviderSetting);
      final response = await dio.get('/models');
      final data = response.data;
      if (data is Map<String, dynamic> && data['data'] is List) {
        return (data['data'] as List).map((e) => ModelInfo(
          id: e['id'] ?? '',
          name: e['id'] ?? '',
        )).toList();
      }
      return _knownModels;
    } catch (e) {
      app_logger.Logger.warning('Failed to fetch OpenAI models, using defaults', error: e);
      return _knownModels;
    }
  }

  @override
  Stream<MessageChunk> streamText(
    dynamic setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) async* {
    final effectiveParams = params ?? const TextGenerationParams();
    yield* _streamViaChatCompletions(setting as db.ProviderSetting, messages, effectiveParams);
  }

  @override
  Future<UIMessage> generateText(
    dynamic setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) async {
    final effectiveParams = params ?? const TextGenerationParams();
    final dio = _buildDio(setting as db.ProviderSetting);
    final body = _buildChatCompletionBody(messages, effectiveParams, false);

    try {
      final response = await dio.post('/chat/completions', data: body);
      final data = response.data;

      final choice = (data['choices'] as List?)?.firstOrNull;
      final messageData = choice?['message'] as Map<String, dynamic>?;

      final parts = <UIMessagePart>[];
      final content = messageData?['content'];
      if (content != null && content is String) {
        parts.add(UIMessagePart.text(content: content));
      }

      final toolCalls = messageData?['tool_calls'] as List?;
      if (toolCalls != null) {
        for (final tc in toolCalls) {
          parts.add(UIMessagePart.tool(
            id: tc['id'] ?? '',
            name: tc['function']['name'] ?? '',
            input: tc['function']['arguments'] is String
                ? jsonDecode(tc['function']['arguments'])
                : (tc['function']['arguments'] ?? {}),
          ));
        }
      }

      final usage = data['usage'];
      TokenUsage? tokenUsage;
      if (usage != null) {
        tokenUsage = TokenUsage(
          promptTokens: usage['prompt_tokens'],
          completionTokens: usage['completion_tokens'],
          totalTokens: usage['total_tokens'],
        );
      }

      return UIMessage(
        id: const Uuid().v4(),
        role: MessageRole.assistant,
        parts: parts,
        createdAt: DateTime.now(),
        modelId: data['model'],
        usage: tokenUsage,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<bool> testConnection(dynamic setting) async {
    try {
      final dio = _buildDio(setting as db.ProviderSetting);
      await dio.get('/models');
      return true;
    } catch (e) {
      app_logger.Logger.error('OpenAI connection test failed', error: e);
      return false;
    }
  }

  Stream<MessageChunk> _streamViaChatCompletions(
    db.ProviderSetting setting,
    List<UIMessage> messages,
    TextGenerationParams params,
  ) async* {
    final dio = _buildDio(setting);
    final body = _buildChatCompletionBody(messages, params, true);

    try {
      final response = await dio.post<ResponseBody>(
        '/chat/completions',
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
        if (payload == '[DONE]') {
          yield MessageChunk(isFinished: true);
          return;
        }

        try {
          final json = jsonDecode(payload) as Map<String, dynamic>;
          yield _parseSSEChunk(json);
        } catch (_) {
          continue;
        }
      }

      yield MessageChunk(isFinished: true);
    } on DioException catch (e) {
      yield MessageChunk(
        error: _extractErrorMessage(e),
        isFinished: true,
      );
    } catch (e) {
      yield MessageChunk(
        error: 'Unexpected error: ${e.toString()}',
        isFinished: true,
      );
    }
  }

  MessageChunk _parseSSEChunk(Map<String, dynamic> json) {
    final choice = (json['choices'] as List?)?.firstOrNull;
    final delta = choice?['delta'] as Map<String, dynamic>? ?? {};
    final textDelta = delta['content'] as String?;
    final finishReason = choice?['finish_reason'];

    UIMessagePart? toolPart;
    final toolCalls = delta['tool_calls'] as List?;
    if (toolCalls != null && toolCalls.isNotEmpty) {
      final tc = toolCalls.first;
      final index = tc['index'] ?? 0;
      final args = tc['function']?['arguments'];
      toolPart = UIMessagePart.tool(
        id: tc['id'] ?? 'call_$index',
        name: tc['function']?['name'] ?? '',
        input: args is String
            ? (args.isNotEmpty ? const JsonDecoder().convert(args) : <String, dynamic>{})
            : (args is Map<String, dynamic> ? args : <String, dynamic>{}),
      );
    }

    final usage = json['usage'];
    TokenUsage? tokenUsage;
    if (usage != null) {
      tokenUsage = TokenUsage(
        promptTokens: usage['prompt_tokens'],
        completionTokens: usage['completion_tokens'],
        totalTokens: usage['total_tokens'],
      );
    }

    return MessageChunk(
      delta: textDelta,
      reasoningDelta: delta['reasoning_content'] as String?,
      toolCallId: toolPart is ToolPart ? toolPart.id : null,
      toolCallName: toolPart is ToolPart ? toolPart.name : null,
      toolCallInput: toolPart is ToolPart ? toolPart.input : null,
      isFinished: finishReason != null,
      tokenUsage: tokenUsage,
      modelId: json['model'],
    );
  }

  Map<String, dynamic> _buildChatCompletionBody(
    List<UIMessage> messages,
    TextGenerationParams params,
    bool stream,
  ) {
    return {
      'model': params.modelId ?? 'gpt-4o-mini',
      'messages': messages.map(_convertUIMessageToOpenAI).toList(),
      'stream': stream,
      if (params.temperature != null) 'temperature': params.temperature,
      if (params.topP != null) 'top_p': params.topP,
      if (params.maxTokens != null) 'max_tokens': params.maxTokens,
      if (params.stopSequences != null && params.stopSequences!.isNotEmpty)
        'stop': params.stopSequences,
    };
  }

  Map<String, dynamic> _convertUIMessageToOpenAI(UIMessage msg) {
    final content = msg.role == MessageRole.user
        ? _convertPartsToContentArray(msg.parts)
        : _extractTextContent(msg);

    return {
      'role': msg.role.name,
      'content': content,
    };
  }

  dynamic _convertPartsToContentArray(List<UIMessagePart> parts) {
    final hasNonText = parts.any((p) => p is! TextPart);
    if (!hasNonText) {
      return parts.whereType<TextPart>().map((p) => p.content).join('\n');
    }

    return parts.map((part) {
      if (part is TextPart) {
        return {'type': 'text', 'text': part.content};
      } else if (part is ImagePart) {
        final imageUrl = part.base64 != null
            ? 'data:${part.mimeType ?? 'image/png'};base64,${part.base64}'
            : part.url;
        return {
          'type': 'image_url',
          'image_url': {'url': imageUrl},
        };
      } else if (part is DocumentPart) {
        return {
          'type': 'text',
          'text': '[Document: ${part.fileName}]\n${part.content}',
        };
      } else if (part is ToolPart) {
        return {
          'type': 'text',
          'text': '[Tool: ${part.name}] ${jsonEncode(part.input)}',
        };
      } else if (part is ReasoningPart) {
        return {'type': 'text', 'text': part.text};
      } else {
        return {'type': 'text', 'text': ''};
      }
    }).toList();
  }

  String _extractTextContent(UIMessage msg) {
    return msg.parts
        .whereType<TextPart>()
        .map((p) => p.content)
        .join('\n');
  }

  Dio _buildDio(db.ProviderSetting setting) {
    final headers = <String, String>{
      'Authorization': 'Bearer ${setting.apiKey}',
      'Content-Type': 'application/json',
    };

    final baseUrl = setting.baseUrl.endsWith('/')
        ? setting.baseUrl.replaceAll(RegExp(r'/+$'), '')
        : setting.baseUrl;

    return Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: setting.requestTimeout),
      receiveTimeout: Duration(seconds: setting.requestTimeout * 2),
      headers: headers,
    ));
  }

  String _extractErrorMessage(DioException e) {
    if (e.response?.data is Map<String, dynamic>) {
      final errData = e.response!.data as Map<String, dynamic>;
      final msg = errData['error'];
      if (msg is Map<String, dynamic>) {
        return msg['message'] ?? e.message ?? 'Unknown API error';
      }
      return msg?.toString() ?? e.message ?? 'Unknown API error';
    }
    return e.message ?? 'Network error';
  }

  Exception _handleDioError(DioException e) {
    final msg = _extractErrorMessage(e);
    return Exception('OpenAI API Error: $msg');
  }
}
