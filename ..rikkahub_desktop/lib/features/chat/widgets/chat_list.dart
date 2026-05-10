import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../services/ai/models/ai_models.dart';
import 'message/chat_message.dart';

class ChatList extends StatefulWidget {
  final List<UIMessage> messages;
  final UIMessage? currentResponse;
  final bool isLoading;
  final ScrollController? scrollController;
  final void Function(UIMessage)? onCopy;
  final void Function(UIMessage)? onRegenerate;
  final void Function(UIMessage)? onEdit;
  final void Function(UIMessage)? onDelete;
  final void Function(UIMessage)? onFork;
  final void Function(UIMessage)? onToggleFavorite;
  final void Function(UIMessage)? onTranslate;
  final Map<String, bool>? favoriteMessages;
  final bool showAssistantBubble;

  const ChatList({
    super.key,
    required this.messages,
    this.currentResponse,
    this.isLoading = false,
    this.scrollController,
    this.onCopy,
    this.onRegenerate,
    this.onEdit,
    this.onDelete,
    this.onFork,
    this.onToggleFavorite,
    this.onTranslate,
    this.favoriteMessages,
    this.showAssistantBubble = false,
  });

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  late ScrollController _scrollController;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void didUpdateWidget(covariant ChatList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.messages.length != widget.messages.length ||
        oldWidget.currentResponse != widget.currentResponse ||
        oldWidget.isLoading != widget.isLoading) {
      _scheduleAutoScroll();
    }
  }

  void _scheduleAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer(const Duration(milliseconds: 50), () {
      if (mounted) _scrollToBottom(animated: true);
    });
  }

  Future<void> _scrollToBottom({bool animated = true}) async {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (animated) {
      await _scrollController.animateTo(
        maxScroll,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    } else {
      _scrollController.jumpTo(maxScroll);
    }
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    if (widget.scrollController == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  int get _totalItemCount {
    var count = widget.messages.length;
    if (widget.currentResponse != null) count++;
    if (widget.isLoading && widget.currentResponse == null) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    if (_totalItemCount == 0) {
      return _buildEmptyPlaceholder(context);
    }

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: _totalItemCount,
      itemBuilder: (context, index) {
        final reversedIndex = _totalItemCount - 1 - index;
        return _buildItem(reversedIndex);
      },
    );
  }

  Widget _buildItem(int index) {
    if (index < widget.messages.length) {
      final message = widget.messages[index];
      final isLastMessage = index == widget.messages.length - 1;
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: ChatMessage(
          message: message,
          isLoading: false,
          isLastMessage: isLastMessage,
          showAssistantBubble: widget.showAssistantBubble,
          onCopy: widget.onCopy != null ? () => widget.onCopy!(message) : null,
          onRegenerate: widget.onRegenerate != null ? () => widget.onRegenerate!(message) : null,
          onEdit: widget.onEdit != null ? () => widget.onEdit!(message) : null,
          onDelete: widget.onDelete != null ? () => widget.onDelete!(message) : null,
          onFork: widget.onFork != null ? () => widget.onFork!(message) : null,
          onToggleFavorite: widget.onToggleFavorite != null ? () => widget.onToggleFavorite!(message) : null,
          isFavorite: widget.favoriteMessages?[message.id] ?? false,
        ),
      );
    }

    if (widget.currentResponse != null && index == widget.messages.length) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: ChatMessage(
          message: widget.currentResponse!,
          isLoading: true,
          isLastMessage: true,
          showAssistantBubble: widget.showAssistantBubble,
        ),
      );
    }

    if (widget.isLoading && widget.currentResponse == null &&
        index == widget.messages.length) {
      return const Padding(
        padding: EdgeInsets.only(left: 48, bottom: 16, top: 4),
        child: _TypingIndicator(),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildEmptyPlaceholder(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 72,
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            '开始一段对话',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '在下方输入框中发送消息',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final animation = Tween<double>(begin: 0, end: 1).animate(
              CurvedAnimation(
                parent: _controller,
                curve: Interval(delay, delay + 0.4, curve: Curves.easeInOut),
              ),
            );
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(
                  alpha: 0.4 + animation.value * 0.6,
                ),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}
