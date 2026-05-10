import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../services/ai/models/ai_models.dart';

class MessageActions extends StatelessWidget {
  final UIMessage message;
  final bool isLoading;
  final VoidCallback? onCopy;
  final VoidCallback? onRegenerate;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onFork;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onTranslate;
  final bool isFavorite;

  const MessageActions({
    super.key,
    required this.message,
    this.isLoading = false,
    this.onCopy,
    this.onRegenerate,
    this.onEdit,
    this.onDelete,
    this.onFork,
    this.onToggleFavorite,
    this.onTranslate,
    this.isFavorite = false,
  });

  bool get isUser => message.role == MessageRole.user;
  bool get isAssistant => message.role == MessageRole.assistant;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ActionButton(
          icon: Icons.copy_outlined,
          tooltip: '复制',
          onPressed: onCopy ?? () => _copyToClipboard(context),
        ),
        if (isAssistant) ...[
          _ActionButton(
            icon: Icons.refresh,
            tooltip: '重新生成',
            onPressed: isLoading ? null : onRegenerate,
          ),
          _ActionButton(
            icon: Icons.volume_up_outlined,
            tooltip: '朗读',
            onPressed: isLoading ? null : () {},
          ),
          _ActionButton(
            icon: Icons.translate,
            tooltip: '翻译',
            onPressed: onTranslate,
          ),
        ],
        if (isUser)
          _ActionButton(
            icon: Icons.edit_outlined,
            tooltip: '编辑',
            onPressed: onEdit,
          ),
        _ActionButton(
          icon: isFavorite ? Icons.favorite : Icons.favorite_border,
          tooltip: isFavorite ? '取消收藏' : '收藏',
          onPressed: onToggleFavorite,
          isActive: isFavorite,
        ),
        _ActionButton(
          icon: Icons.call_split,
          tooltip: '分支',
          onPressed: onFork,
        ),
        _ActionButton(
          icon: Icons.delete_outline,
          tooltip: '删除',
          onPressed: onDelete,
          isDestructive: true,
        ),
      ],
    );
  }

  void _copyToClipboard(BuildContext context) {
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

  String _extractText(UIMessage msg) {
    final buffer = StringBuffer();
    for (final part in msg.parts) {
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

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool isActive;
  final bool isDestructive;

  const _ActionButton({
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.isActive = false,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null;

    Color getIconColor() {
      if (isDisabled) {
        return theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.38);
      }
      if (isDestructive) {
        return theme.colorScheme.error;
      }
      if (isActive) {
        return theme.colorScheme.primary;
      }
      return theme.colorScheme.onSurfaceVariant;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Tooltip(
          message: tooltip,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Icon(
              icon,
              size: 18,
              color: getIconColor(),
            ),
          ),
        ),
      ),
    );
  }
}
