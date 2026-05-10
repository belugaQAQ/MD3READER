import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../services/ai/models/ai_models.dart';
import 'message_bubble.dart';
import 'typing_indicator.dart';

class ChatMessageList extends StatefulWidget {
  final List<UIMessage> messages;
  final UIMessage? currentResponse;
  final bool isLoading;
  final ScrollController? scrollController;

  const ChatMessageList({
    super.key,
    required this.messages,
    this.currentResponse,
    this.isLoading = false,
    this.scrollController,
  });

  @override
  State<ChatMessageList> createState() => _ChatMessageListState();
}

class _ChatMessageListState extends State<ChatMessageList> {
  late ScrollController _scrollController;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void didUpdateWidget(covariant ChatMessageList oldWidget) {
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
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _totalItemCount,
      itemBuilder: (context, index) {
        final reversedIndex = _totalItemCount - 1 - index;
        return _buildItem(reversedIndex);
      },
    );
  }

  Widget _buildItem(int index) {
    if (index < widget.messages.length) {
      return MessageBubble(message: widget.messages[index]);
    }

    if (widget.currentResponse != null && index == widget.messages.length) {
      return MessageBubble(message: widget.currentResponse!);
    }

    if (widget.isLoading && widget.currentResponse == null &&
        index == widget.messages.length) {
      return const Padding(
        padding: EdgeInsets.only(left: 48, bottom: 8, top: 4),
        child: TypingIndicator(),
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
          Icon(Icons.chat_bubble_outline_rounded, size: 72,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text('开始一段对话', style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          )),
          const SizedBox(height: 8),
          Text('在下方输入框中发送消息', style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
          )),
        ],
      ),
    );
  }
}
