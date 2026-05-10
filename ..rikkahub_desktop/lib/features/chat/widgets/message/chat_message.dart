import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';
import 'message_avatar.dart';
import 'message_content.dart';
import 'message_actions.dart';

class ChatMessage extends StatelessWidget {
  final UIMessage message;
  final bool isLoading;
  final bool isLastMessage;
  final VoidCallback? onRegenerate;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final VoidCallback? onFork;
  final VoidCallback? onToggleFavorite;
  final bool isFavorite;
  final bool showAssistantBubble;

  const ChatMessage({
    super.key,
    required this.message,
    this.isLoading = false,
    this.isLastMessage = false,
    this.onRegenerate,
    this.onEdit,
    this.onDelete,
    this.onCopy,
    this.onFork,
    this.onToggleFavorite,
    this.isFavorite = false,
    this.showAssistantBubble = false,
  });

  bool get isUser => message.role == MessageRole.user;
  bool get isAssistant => message.role == MessageRole.assistant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasContent = message.parts.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasContent) _buildAvatarRow(context, theme),
        if (hasContent) const SizedBox(height: 4),
        MessageContent(
          message: message,
          isLoading: isLoading,
          showAssistantBubble: showAssistantBubble,
          onUserMessageClick: isUser ? onEdit : null,
        ),
        if (message.translation != null) ...[
          const SizedBox(height: 4),
          _buildTranslation(message.translation!, theme),
        ],
        if (_shouldShowActions) ...[
          const SizedBox(height: 4),
          MessageActions(
            message: message,
            isLoading: isLoading,
            onCopy: onCopy,
            onRegenerate: onRegenerate,
            onEdit: onEdit,
            onDelete: onDelete,
            onFork: onFork,
            onToggleFavorite: onToggleFavorite,
            isFavorite: isFavorite,
          ),
        ],
        if (message.createdAt != null) ...[
          const SizedBox(height: 2),
          _buildMessageInfo(theme),
        ],
      ],
    );
  }

  Widget _buildAvatarRow(BuildContext context, ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: isAssistant
              ? _buildAssistantHeader(theme)
              : const SizedBox.shrink(),
        ),
        Expanded(
          child: isUser
              ? _buildUserHeader(theme)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildAssistantHeader(ThemeData theme) {
    return Row(
      children: [
        MessageAvatar.assistant(
          size: 28,
          isLoading: isLoading,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '助手',
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (message.modelId != null)
                Text(
                  message.modelId!,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUserHeader(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '你',
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (message.createdAt != null)
                Text(
                  _formatTime(message.createdAt!),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        MessageAvatar.user(size: 28),
      ],
    );
  }

  Widget _buildTranslation(String translation, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.translate,
                size: 14,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 4),
              Text(
                '翻译',
                style: AppTextStyles.labelSmall.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          SelectableText(
            translation,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildMessageInfo(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        _formatTime(message.createdAt!),
        style: AppTextStyles.labelSmall.copyWith(
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  bool get _shouldShowActions {
    if (isLastMessage && isLoading) return false;
    return message.parts.isNotEmpty;
  }

  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
