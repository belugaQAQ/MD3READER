import 'package:flutter/material.dart';
import '../../../../services/ai/models/ai_models.dart';

class MessageAvatar extends StatelessWidget {
  final MessageRole role;
  final double size;
  final bool isLoading;

  const MessageAvatar({
    super.key,
    required this.role,
    this.size = 36,
    this.isLoading = false,
  });

  factory MessageAvatar.assistant({
    Key? key,
    double size = 36,
    bool isLoading = false,
  }) {
    return MessageAvatar(
      key: key,
      role: MessageRole.assistant,
      size: size,
      isLoading: isLoading,
    );
  }

  factory MessageAvatar.user({
    Key? key,
    double size = 36,
  }) {
    return MessageAvatar(
      key: key,
      role: MessageRole.user,
      size: size,
      isLoading: false,
    );
  }

  bool get isUser => role == MessageRole.user;
  bool get isAssistant => role == MessageRole.assistant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isAssistant) {
      return _buildAssistantAvatar(theme);
    }

    return _buildUserAvatar(theme);
  }

  Widget _buildAssistantAvatar(ThemeData theme) {
    return Stack(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                theme.colorScheme.primaryContainer,
                theme.colorScheme.secondaryContainer,
              ],
            ),
            borderRadius: BorderRadius.circular(size / 3),
          ),
          child: Center(
            child: Icon(
              Icons.auto_awesome,
              size: size * 0.5,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        if (isLoading)
          Positioned.fill(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              strokeCap: StrokeCap.round,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUserAvatar(ThemeData theme) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(size / 3),
      ),
      child: Center(
        child: Icon(
          Icons.person,
          size: size * 0.5,
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}
