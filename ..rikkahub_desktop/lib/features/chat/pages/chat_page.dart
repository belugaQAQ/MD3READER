import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_list.dart';
import '../widgets/chat_input/chat_input.dart';
import '../../../data/providers/current_provider_provider.dart';

class ChatPage extends ConsumerStatefulWidget {
  final String? conversationId;

  const ChatPage({super.key, this.conversationId});

  @override
  ConsumerState<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProvider);
    final chatNotifier = ref.read(chatProvider.notifier);
    final theme = Theme.of(context);
    final providerSetting = ref.watch(currentProviderSettingProvider);

    final currentModel = providerSetting?.models.isNotEmpty == true
        ? providerSetting!.models.first
        : null;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: _buildAppBar(theme, chatState, chatNotifier),
      body: Column(
        children: [
          Expanded(
            child: ChatList(
              messages: chatState.messages,
              currentResponse: chatState.currentResponse,
              isLoading: chatState.isLoading,
              scrollController: _scrollController,
              onCopy: (message) => _copyMessage(message),
              onRegenerate: (message) => _regenerateMessage(message, chatNotifier),
              onEdit: (message) => _editMessage(message, chatNotifier),
              onDelete: (message) => _deleteMessage(message, chatNotifier),
              showAssistantBubble: false,
            ),
          ),
          if (chatState.error != null)
            _buildErrorBar(theme, chatState, chatNotifier),
          ChatInput(
            inputText: chatState.inputText,
            onTextChanged: (text) => chatNotifier.updateInputText(text),
            onSend: () => _sendMessage(chatNotifier),
            onStop: () => chatNotifier.stopGeneration(),
            isLoading: chatState.isLoading,
            attachments: chatState.attachments,
            onAttachmentAdded: (part) => chatNotifier.addAttachment(part),
            onAttachmentRemoved: (index) => chatNotifier.removeAttachment(index),
            currentProvider: providerSetting,
            currentModel: currentModel,
            availableModels: providerSetting?.models ?? [],
            onModelChanged: (model) {
              chatNotifier.setModel(model.modelId);
            },
            enableWebSearch: chatState.enableWebSearch,
            onToggleWebSearch: () => chatNotifier.toggleWebSearch(),
            isEditing: chatState.editingMessageId != null,
            onCancelEdit: () => chatNotifier.cancelEditing(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    ThemeData theme,
    ChatState chatState,
    ChatNotifier chatNotifier,
  ) {
    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.conversationId != null ? '对话' : '新对话',
            style: theme.textTheme.titleMedium,
          ),
          if (chatState.messages.isNotEmpty)
            Text(
              '${chatState.messages.length} 条消息',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
      actions: [
        if (chatState.isLoading)
          IconButton(
            onPressed: () => chatNotifier.stopGeneration(),
            icon: const Icon(Icons.stop_rounded),
            tooltip: '停止生成',
          ),
        IconButton(
          onPressed: () => _clearChat(chatNotifier),
          icon: const Icon(Icons.refresh_rounded),
          tooltip: '清空对话',
        ),
      ],
    );
  }

  Widget _buildErrorBar(
    ThemeData theme,
    ChatState chatState,
    ChatNotifier chatNotifier,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: theme.colorScheme.errorContainer.withValues(alpha: 0.1),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            size: 18,
            color: theme.colorScheme.error,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              chatState.error!,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
          IconButton(
            iconSize: 18,
            icon: const Icon(Icons.close),
            onPressed: () => chatNotifier.clearError(),
          ),
        ],
      ),
    );
  }

  void _sendMessage(ChatNotifier chatNotifier) {
    chatNotifier.sendMessage(
      conversationId: widget.conversationId ??
          DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }

  void _copyMessage(message) {
    final text = _extractText(message);
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('已复制到剪贴板'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _regenerateMessage(message, ChatNotifier chatNotifier) {
    chatNotifier.regenerateMessage(message.id);
  }

  void _editMessage(message, ChatNotifier chatNotifier) {
    chatNotifier.startEditing(message.id);
  }

  void _deleteMessage(message, ChatNotifier chatNotifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('删除消息'),
        content: const Text('确定要删除这条消息吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              chatNotifier.deleteMessage(message.id);
            },
            child: const Text('删除'),
          ),
        ],
      ),
    );
  }

  void _clearChat(ChatNotifier chatNotifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('清空对话'),
        content: const Text('确定要清空当前对话吗？此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              chatNotifier.clearChat();
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  String _extractText(message) {
    final buffer = StringBuffer();
    for (final part in message.parts) {
      part.when(
        text: (content) {
          if (buffer.isNotEmpty) buffer.write('\n');
          buffer.write(content);
        },
        image: (_, __, ___) {},
        video: (_) {},
        audio: (_) {},
        document: (_, __, ___, ____) {},
        reasoning: (_, __) {},
        tool: (_, __, ___, ____, _____) {},
      );
    }
    return buffer.toString();
  }
}
