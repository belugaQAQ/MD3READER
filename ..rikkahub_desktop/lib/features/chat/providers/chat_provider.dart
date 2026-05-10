import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/ai/models/ai_models.dart';
import '../../../services/ai/chat_service.dart';
import '../../../data/providers/current_provider_provider.dart';
import '../../../data/providers/current_assistant_provider.dart';
import '../../../services/ai/models/text_generation_params.dart';

export '../../../services/ai/chat_service.dart' show chatServiceProvider;

class ChatState {
  final List<UIMessage> messages;
  final bool isLoading;
  final String? error;
  final UIMessage? currentResponse;
  final String inputText;
  final List<UIMessagePart> attachments;
  final Set<String> favoriteMessageIds;
  final String? editingMessageId;
  final String? currentModelId;
  final bool enableWebSearch;

  const ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
    this.currentResponse,
    this.inputText = '',
    this.attachments = const [],
    this.favoriteMessageIds = const {},
    this.editingMessageId,
    this.currentModelId,
    this.enableWebSearch = false,
  });

  ChatState copyWith({
    List<UIMessage>? messages,
    bool? isLoading,
    String? error,
    UIMessage? currentResponse,
    String? inputText,
    List<UIMessagePart>? attachments,
    Set<String>? favoriteMessageIds,
    String? editingMessageId,
    String? currentModelId,
    bool? enableWebSearch,
    bool clearError = false,
    bool clearEditingMessageId = false,
    bool clearCurrentModelId = false,
    bool clearCurrentResponse = false,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      currentResponse: clearCurrentResponse ? null : (currentResponse ?? this.currentResponse),
      inputText: inputText ?? this.inputText,
      attachments: attachments ?? this.attachments,
      favoriteMessageIds: favoriteMessageIds ?? this.favoriteMessageIds,
      editingMessageId: clearEditingMessageId ? null : (editingMessageId ?? this.editingMessageId),
      currentModelId: clearCurrentModelId ? null : (currentModelId ?? this.currentModelId),
      enableWebSearch: enableWebSearch ?? this.enableWebSearch,
    );
  }

  bool isFavorite(String messageId) => favoriteMessageIds.contains(messageId);
}

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  return ChatNotifier(
    ref.watch(chatServiceProvider),
    ref.watch(currentProviderSettingProvider.notifier),
    ref.watch(currentAssistantProvider.notifier),
  );
});

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatService _chatService;
  final CurrentProviderNotifier _providerNotifier;
  final CurrentAssistantNotifier _assistantNotifier;
  StreamSubscription<GenerationState>? _generationSub;

  ChatNotifier(
    this._chatService,
    this._providerNotifier,
    this._assistantNotifier,
  ) : super(const ChatState());

  Future<void> sendMessage({required String conversationId}) async {
    if (state.inputText.trim().isEmpty && state.attachments.isEmpty) return;

    final providerSetting = _providerNotifier.state;
    if (providerSetting == null) {
      state = state.copyWith(
        error: '请先配置API提供商（设置 → 服务提供商）',
      );
      return;
    }

    final provider = _providerNotifier.getProvider();
    if (provider == null) {
      state = state.copyWith(
        error: '无法创建AI提供商实例',
      );
      return;
    }

    final assistantState = _assistantNotifier.state;
    final assistant = assistantState.currentAssistant;
    final modelId = state.currentModelId ??
        assistant?.modelId ??
        (providerSetting.models.isNotEmpty ? providerSetting.models.first.modelId : 'gpt-4o-mini');

    final parts = <UIMessagePart>[...state.attachments];
    if (state.inputText.trim().isNotEmpty) {
      parts.add(UIMessagePart.text(content: state.inputText));
    }

    final userMessage = UIMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: MessageRole.user,
      parts: parts,
      createdAt: DateTime.now(),
    );

    state = state.copyWith(
      inputText: '',
      attachments: [],
      isLoading: true,
      clearError: true,
      clearCurrentResponse: true,
      messages: [...state.messages, userMessage],
    );

    final params = TextGenerationParams(
      temperature: assistant?.temperature,
      maxTokens: assistant?.contextMessageSize,
    );

    _generationSub?.cancel();
    _generationSub = _chatService.sendMessage(
      conversationId: conversationId,
      userMessage: userMessage,
      provider: provider,
      setting: providerSetting,
      params: params,
      modelId: modelId,
    ).listen((genState) {
      if (genState.status == ChatSessionStatus.generating ||
          genState.status == ChatSessionStatus.waitingForApproval) {
        state = state.copyWith(
          isLoading: genState.status == ChatSessionStatus.generating,
          currentResponse: genState.currentResponse,
          clearError: true,
        );
      } else if (genState.status == ChatSessionStatus.idle) {
        if (genState.currentResponse != null) {
          state = state.copyWith(
            isLoading: false,
            clearCurrentResponse: true,
            messages: [...state.messages, genState.currentResponse!],
          );
        } else {
          state = state.copyWith(isLoading: false, clearCurrentResponse: true);
        }
      } else if (genState.status == ChatSessionStatus.error) {
        state = state.copyWith(
          isLoading: false,
          error: genState.error,
          clearCurrentResponse: true,
        );
      }
    });
  }

  void updateInputText(String text) {
    state = state.copyWith(inputText: text);
  }

  void addAttachment(UIMessagePart part) {
    state = state.copyWith(attachments: [...state.attachments, part]);
  }

  void removeAttachment(int index) {
    final newAttachments = [...state.attachments];
    newAttachments.removeAt(index);
    state = state.copyWith(attachments: newAttachments);
  }

  void stopGeneration() {
    _generationSub?.cancel();
    _generationSub = null;
    if (state.currentResponse != null) {
      state = state.copyWith(
        isLoading: false,
        messages: [...state.messages, state.currentResponse!],
        clearCurrentResponse: true,
      );
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  void deleteMessage(String messageId) {
    final newMessages = state.messages.where((m) => m.id != messageId).toList();
    state = state.copyWith(messages: newMessages);
  }

  void editMessage(String messageId, String newContent) {
    final newMessages = state.messages.map((m) {
      if (m.id == messageId) {
        return UIMessage(
          id: m.id,
          role: m.role,
          parts: [UIMessagePart.text(content: newContent)],
          createdAt: m.createdAt,
          modelId: m.modelId,
          usage: m.usage,
          translation: m.translation,
        );
      }
      return m;
    }).toList();
    state = state.copyWith(
      messages: newMessages,
      clearEditingMessageId: true,
    );
  }

  void startEditing(String messageId) {
    final message = state.messages.firstWhere((m) => m.id == messageId);
    final textPart = message.parts.firstWhere(
      (p) => p is TextPart,
      orElse: () => UIMessagePart.text(content: ''),
    );
    state = state.copyWith(
      editingMessageId: messageId,
      inputText: textPart is TextPart ? textPart.content : '',
    );
  }

  void cancelEditing() {
    state = state.copyWith(
      clearEditingMessageId: true,
      inputText: '',
    );
  }

  void toggleFavorite(String messageId) {
    final newFavorites = Set<String>.from(state.favoriteMessageIds);
    if (newFavorites.contains(messageId)) {
      newFavorites.remove(messageId);
    } else {
      newFavorites.add(messageId);
    }
    state = state.copyWith(favoriteMessageIds: newFavorites);
  }

  void clearChat() {
    state = const ChatState();
  }

  void setModel(String? modelId) {
    state = state.copyWith(currentModelId: modelId);
  }

  void toggleWebSearch() {
    state = state.copyWith(enableWebSearch: !state.enableWebSearch);
  }

  void regenerateMessage(String messageId) {
    final messageIndex = state.messages.indexWhere((m) => m.id == messageId);
    if (messageIndex == -1) return;

    final messagesBeforeRegenerate = state.messages.sublist(0, messageIndex);
    state = state.copyWith(messages: messagesBeforeRegenerate);

    final lastUserMessage = messagesBeforeRegenerate.lastWhere(
      (m) => m.role == MessageRole.user,
      orElse: () => state.messages.first,
    );

    final providerSetting = _providerNotifier.state;
    if (providerSetting == null) return;

    final provider = _providerNotifier.getProvider();
    if (provider == null) return;

    final assistantState = _assistantNotifier.state;
    final assistant = assistantState.currentAssistant;
    final modelId = state.currentModelId ??
        assistant?.modelId ??
        (providerSetting.models.isNotEmpty ? providerSetting.models.first.modelId : 'gpt-4o-mini');

    state = state.copyWith(isLoading: true, clearCurrentResponse: true);

    final params = TextGenerationParams(
      temperature: assistant?.temperature,
      maxTokens: assistant?.contextMessageSize,
    );

    _generationSub?.cancel();
    _generationSub = _chatService.sendMessage(
      conversationId: DateTime.now().millisecondsSinceEpoch.toString(),
      userMessage: lastUserMessage,
      provider: provider,
      setting: providerSetting,
      params: params,
      modelId: modelId,
    ).listen((genState) {
      if (genState.status == ChatSessionStatus.generating) {
        state = state.copyWith(
          isLoading: true,
          currentResponse: genState.currentResponse,
        );
      } else if (genState.status == ChatSessionStatus.idle) {
        if (genState.currentResponse != null) {
          state = state.copyWith(
            isLoading: false,
            clearCurrentResponse: true,
            messages: [...state.messages, genState.currentResponse!],
          );
        } else {
          state = state.copyWith(isLoading: false, clearCurrentResponse: true);
        }
      } else if (genState.status == ChatSessionStatus.error) {
        state = state.copyWith(
          isLoading: false,
          error: genState.error,
          clearCurrentResponse: true,
        );
      }
    });
  }

  @override
  void dispose() {
    _generationSub?.cancel();
    super.dispose();
  }
}