import 'dart:async';
import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../data/repositories/message_node_repository.dart';
import '../../core/utils/error_handler.dart';
import 'models/ai_models.dart';
import 'models/message_chunk.dart';
import 'models/text_generation_params.dart';
import 'provider/ai_provider.dart';
import 'message_processor.dart';
import 'tool_executor.dart';

part 'chat_service.freezed.dart';

enum ChatSessionStatus { idle, generating, waitingForApproval, error }

@freezed
class GenerationState with _$GenerationState {
  const factory GenerationState({
    @Default(ChatSessionStatus.idle) ChatSessionStatus status,
    UIMessage? currentResponse,
    List<UIMessage>? pendingMessages,
    String? error,
    TokenUsage? tokenUsage,
  }) = _GenerationState;
}

final chatServiceProvider = Provider<ChatService>((ref) {
  return ChatService(
    ref.watch(conversationRepositoryProvider),
    ref.watch(messageNodeRepositoryProvider),
  );
});

class ChatService {
  final ConversationRepository _conversationRepo;
  final MessageNodeRepository _messageNodeRepo;
  final ToolExecutor _toolExecutor = ToolExecutor();
  static final Uuid _uuid = const Uuid();

  ChatService(this._conversationRepo, this._messageNodeRepo);

  Stream<GenerationState> sendMessage({
    required String conversationId,
    required UIMessage userMessage,
    AiProvider? provider,
    dynamic setting,
    TextGenerationParams? params,
    String? modelId,
  }) async* {
    if (provider == null || setting == null) {
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: '请先在设置中配置API提供商',
      );
      return;
    }
    try {
      yield* _processUserMessage(conversationId, userMessage);

      yield const GenerationState(status: ChatSessionStatus.generating);

      final history = await _getMessageHistory(conversationId);
      final messages = [...history, userMessage];

      UIMessage? response;

      await for (final chunk in provider.streamText(
        setting, 
        messages, 
        params: params?.copyWith(modelId: modelId) ?? TextGenerationParams(modelId: modelId),
      )) {
        if (chunk.error != null) {
          yield GenerationState(
            status: ChatSessionStatus.error,
            error: chunk.error,
          );
          return;
        }

        response ??= UIMessage.assistantText(_uuid.v4(), '');

        response = MessageProcessor.appendChunk(response, chunk);

        yield GenerationState(
          status: ChatSessionStatus.generating,
          currentResponse: response,
          tokenUsage: chunk.tokenUsage,
        );

        if (_hasPendingTools(response)) {
          yield GenerationState(
            status: ChatSessionStatus.waitingForApproval,
            currentResponse: response,
          );
        }
      }

      if (response != null) {
        await _saveAssistantMessage(conversationId, response);
      }

      yield GenerationState(
        status: ChatSessionStatus.idle,
        currentResponse: response,
      );
    } on SocketException catch (e) {
      ErrorHandler.handleError(e, StackTrace.current);
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: '网络连接失败，请检查网络设置后重试',
      );
    } on TimeoutException catch (e) {
      ErrorHandler.handleError(e, StackTrace.current);
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: '请求超时，请稍后重试',
      );
    } on FormatException catch (e) {
      ErrorHandler.handleError(e, StackTrace.current);
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: '服务器返回数据格式错误，请检查 API 配置',
      );
    } catch (e, st) {
      ErrorHandler.handleError(e, st);
      final errorMessage = _extractErrorMessage(e);
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: errorMessage,
      );
    }
  }

  Stream<GenerationState> _processUserMessage(String conversationId, UIMessage message) async* {
    try {
      await _saveUserMessage(conversationId, message);
      yield GenerationState(status: ChatSessionStatus.idle);
    } catch (e, st) {
      ErrorHandler.handleError(e, st);
      yield GenerationState(
        status: ChatSessionStatus.error,
        error: '保存用户消息失败: ${ErrorHandler.toAppException(e).userFriendlyMessage}',
      );
    }
  }

  Future<List<UIMessage>> _getMessageHistory(String conversationId) async {
    try {
      final nodes = await _messageNodeRepo.getMessageNodesByConversationId(conversationId);
      final messages = <UIMessage>[];
      for (final node in nodes) {
        for (final msg in node.messages) {
          messages.add(msg);
        }
      }
      return messages;
    } catch (e, st) {
      ErrorHandler.handleError(e, st);
      rethrow;
    }
  }

  Future<void> _saveUserMessage(String conversationId, UIMessage message) async {
    final nodeId = _uuid.v4();
    final currentIndex = await _messageNodeRepo.getMaxIndexByConversationId(conversationId);
    final newIndex = currentIndex + 1;
    
    await _messageNodeRepo.createMessageNode(
      id: nodeId,
      conversationId: conversationId,
      index: newIndex,
      messages: [message],
      selectIndex: 0,
    );
  }

  Future<void> _saveAssistantMessage(String conversationId, UIMessage message) async {
    final nodeId = _uuid.v4();
    final currentIndex = await _messageNodeRepo.getMaxIndexByConversationId(conversationId);
    final newIndex = currentIndex + 1;
    
    final finishedMessage = message.copyWith(
      finishedAt: DateTime.now(),
    );

    await _messageNodeRepo.createMessageNode(
      id: nodeId,
      conversationId: conversationId,
      index: newIndex,
      messages: [finishedMessage],
      selectIndex: 0,
    );
  }

  bool _hasPendingTools(UIMessage? message) {
    if (message == null) return false;
    for (final part in message.parts) {
      if (part is ToolPart && part.approvalState == ToolApprovalState.pending) {
        return true;
      }
    }
    return false;
  }

  String _extractErrorMessage(dynamic error) {
    if (error.toString().contains('SocketException')) {
      return '网络连接错误，请检查网络设置';
    }
    if (error.toString().contains('TimeoutException')) {
      return '请求超时，请稍后重试';
    }
    if (error.toString().contains('401') || error.toString().contains('Unauthorized')) {
      return 'API 认证失败，请检查 API Key 是否正确';
    }
    if (error.toString().contains('403') || error.toString().contains('Forbidden')) {
      return 'API 访问被拒绝，请检查权限设置';
    }
    if (error.toString().contains('429') || error.toString().contains('Too Many Requests')) {
      return 'API 请求过于频繁，请稍后再试';
    }
    if (error.toString().contains('500') || error.toString().contains('Internal Server Error')) {
      return '服务器内部错误，请稍后重试';
    }
    if (error.toString().contains('503') || error.toString().contains('Service Unavailable')) {
      return '服务暂时不可用，请稍后重试';
    }
    
    final appException = ErrorHandler.toAppException(error);
    if (appException.userFriendlyMessage.isNotEmpty && 
        appException.userFriendlyMessage != error.toString()) {
      return appException.userFriendlyMessage;
    }
    
    return '发生未知错误: ${error.toString()}';
  }
}
