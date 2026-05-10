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

class ClaudeProvider extends AiProvider {
  @override
  String get providerType => 'claude';

  @override
  String get displayName => 'Anthropic Claude';

  static const String _apiVersion = '2023-06-01';

  static const List<ModelInfo> _knownModels = [
    ModelInfo(id: 'claude-opus-4-6', name: 'Claude Opus 4.6', contextLength: 200000, capabilities: ['vision', 'tool_use', 'thinking']),
    ModelInfo(id: 'claude-sonnet-4-20250514', name: 'Claude Sonnet 4', contextLength: 200000, capabilities: ['vision', 'tool_use', 'thinking']),
    ModelInfo(id: 'claude-haiku-3-5-20241022', name: 'Claude Haiku 3.5', contextLength: 200000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'claude-3-7-sonnet-20250219', name: 'Claude 3.7 Sonnet', contextLength: 200000, capabilities: ['vision', 'tool_use', 'thinking']),
    ModelInfo(id: 'claude-3-5-sonnet-latest', name: 'Claude 3.5 Sonnet (latest)', contextLength: 200000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'claude-3-5-haiku-latest', name: 'Claude 3.5 Haiku (latest)', contextLength: 200000, capabilities: ['vision', 'tool_use']),
    ModelInfo(id: 'claude-3-opus-20240229', name: 'Claude 3 Opus', contextLength: 200000, capabilities: ['vision', 'tool_use']),
  ];

  @override
  Future<List<ModelInfo>> listModels(ProviderSetting setting) async {
    try {
      final dio = _buildDio(setting);
      final response = await dio.get('/v1/models');
      final data = response.data;
      if (data is Map<String, dynamic> && data['data'] is List) {
        return (data['data'] as List).map((e) => ModelInfo(
          id: e['id'] ?? '',
          name: e['display_name'] ?? e['id'] ?? '',
        )).toList();
      }
      return _knownModels;
    } catch (e) {
      app_logger.Logger.warning('Failed to fetch Claude models, using defaults', error: e);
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
    final body = _buildMessagesBody(messages, effectiveParams);

    try {
      final response = await dio.post<ResponseBody>(
        '/v1/messages',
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

      String? currentEventType;

      await for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isEmpty) continue;

        if (trimmed.startsWith('event:')) {
          currentEventType = trimmed.substring(6).trim();
          continue;
        }

        if (trimmed.startsWith('data:') && currentEventType != null) {
          final payload = trimmed.substring(5).trim();

          try {
            final json = jsonDecode(payload) as Map<String, dynamic>;
            yield _parseSSEEvent(currentEventType, json);
          } catch (_) {
            continue;
          }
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
    final body = _buildMessagesBody(messages, effectiveParams);

    try {
      final response = await dio.post('/v1/messages', data: body);
      final data = response.data;

      final parts = <UIMessagePart>[];
      final contentBlocks = data['content'] as List?;
      if (contentBlocks != null) {
        for (final block in contentBlocks) {
          switch (block['type']) {
            case 'text':
              parts.add(UIMessagePart.text(content: block['text'] ?? ''));
              break;
            case 'tool_use':
              parts.add(UIMessagePart.tool(
                id: block['id'] ?? '',
                name: block['name'] ?? '',
                input: block['input'] is Map ? block['input'] : <String, dynamic>{},
              ));
              break;
            case 'thinking':
              parts.add(UIMessagePart.reasoning(text: block['thinking'] ?? ''));
              break;
          }
        }
      }

      TokenUsage? tokenUsage;
      final usage = data['usage'];
      if (usage != null) {
        tokenUsage = TokenUsage(
          promptTokens: usage['input_tokens'],
          completionTokens: usage['output_tokens'],
          totalTokens: (usage['input_tokens'] ?? 0) + (usage['output_tokens'] ?? 0),
        );
      }

      return UIMessage(
        id: const Uuid().v4(),
        role: MessageRole.assistant,
        parts: parts.isNotEmpty ? parts : [UIMessagePart.text(content: '')],
        createdAt: DateTime.now(),
        finishedAt: DateTime.now(),
        modelId: data['model'],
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
      await dio.get('/v1/models');
      return true;
    } catch (e) {
      app_logger.Logger.error('Claude connection test failed', error: e);
      return false;
    }
  }

  MessageChunk _parseSSEEvent(String eventType, Map<String, dynamic> json) {
    switch (eventType) {
      case 'message_start':
        final msg = json['message'];
        TokenUsage? usage;
        if (msg?['usage'] != null) {
          usage = TokenUsage(
            promptTokens: msg!['usage']['input_tokens'],
            totalTokens: msg['usage']['output_tokens'],
          );
        }
        return MessageChunk(modelId: msg?['model'], tokenUsage: usage);

      case 'content_block_start':
        final block = json['content_block'];
        if (block?['type'] == 'tool_use') {
          return MessageChunk(
            toolCallName: block?['name'],
            toolCallId: block?['id'],
            toolCallInput: block?['input'] as Map<String, dynamic>?,
          );
        }
        return const MessageChunk();

      case 'content_block_delta':
        final delta = json['delta'];
        if (delta?['type'] == 'text_delta') {
          return MessageChunk(delta: delta?['text']);
        } else if (delta?['type'] == 'thinking_delta') {
          return MessageChunk(reasoningDelta: delta?['thinking']);
        } else if (delta?['type'] == 'input_json_delta') {
          return MessageChunk(toolCallInput: delta?['partial_json']);
        }
        return const MessageChunk();

      case 'message_delta':
        final d = json['delta'];
        TokenUsage? usage;
        if (json['usage'] != null) {
          usage = TokenUsage(
            completionTokens: json['usage']['output_tokens'],
          );
        }
        return MessageChunk(isFinished: d?['stop_reason'] != null, tokenUsage: usage);

      case 'error':
        return MessageChunk(
          error: json['error']?['message'] ?? 'Unknown Claude error',
          isFinished: true,
        );

      default:
        return const MessageChunk();
    }
  }

  Map<String, dynamic> _buildMessagesBody(
    List<UIMessage> messages,
    TextGenerationParams params,
  ) {
    final systemParts = <Map<String, dynamic>>[];
    final claudeMessages = <Map<String, dynamic>>[];

    for (final msg in messages) {
      if (msg.role == MessageRole.system) {
        systemParts.add({'type': 'text', 'text': _extractText(msg)});
        continue;
      }

      final role = msg.role == MessageRole.assistant ? 'assistant' : 'user';
      final content = _convertPartsToClaudeContent(msg.parts);

      claudeMessages.add({
        'role': role,
        'content': content,
      });
    }

    final body = <String, dynamic>{
      'model': 'claude-sonnet-4-20250514',
      'max_tokens': params.maxTokens ?? 8192,
      'messages': claudeMessages,
      if (systemParts.isNotEmpty) 'system': systemParts,
      if (params.temperature != null) 'temperature': params.temperature,
      if (params.topP != null) 'top_p': params.topP,
      if (params.stopSequences != null && params.stopSequences!.isNotEmpty)
        'stop_sequences': params.stopSequences,
      if (params.thinkingBudget != null)
        'thinking': {
          'type': 'enabled',
          'budget_tokens': params.thinkingBudget,
        },
      'stream': false,
    };

    return body;
  }

  List<Map<String, dynamic>> _convertPartsToClaudeContent(List<UIMessagePart> parts) {
    final hasNonText = parts.any((p) => p is! TextPart);
    if (!hasNonText) {
      return [{'type': 'text', 'text': parts.whereType<TextPart>().map((p) => p.content).join('\n')}];
    }

    return parts.map((part) {
      if (part is TextPart) {
        return {'type': 'text', 'text': part.content};
      } else if (part is ImagePart) {
        final source = <String, dynamic>{};
        if (part.base64 != null) {
          source['type'] = 'base64';
          source['media_type'] = part.mimeType ?? 'image/png';
          source['data'] = part.base64;
        } else {
          source['type'] = 'url';
          source['url'] = part.url;
        }
        return {
          'type': 'image',
          'source': source,
        };
      } else if (part is DocumentPart) {
        return {
          'type': 'text',
          'text': '[Document: ${part.fileName}]\n${part.content}',
        };
      } else if (part is ToolPart) {
        return {
          'type': 'tool_result',
          'tool_use_id': part.id,
          'content': part.output ?? jsonEncode(part.input),
        };
      } else if (part is ReasoningPart) {
        return {'type': 'text', 'text': part.text};
      } else {
        return {'type': 'text', 'text': ''};
      }
    }).toList();
  }

  String _extractText(UIMessage msg) {
    return msg.parts.whereType<TextPart>().map((p) => p.content).join('\n');
  }

  Dio _buildDio(ProviderSetting setting) {
    final headers = <String, String>{
      'x-api-key': setting.currentKey,
      'anthropic-version': _apiVersion,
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
      final err = errData['error'];
      if (err is Map<String, dynamic>) {
        return err['message'] ?? e.message ?? 'Unknown API error';
      }
      return err?.toString() ?? e.message ?? 'Unknown API error';
    }
    return e.message ?? 'Network error';
  }

  Exception _handleDioError(DioException e) {
    final msg = _extractErrorMessage(e);
    return Exception('Claude API Error: $msg');
  }
}
