import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final bool isLoading;
  final bool isEmpty;
  final VoidCallback? onSend;
  final VoidCallback? onStop;
  final VoidCallback? onAddAttachment;

  const ActionButtons({
    super.key,
    this.isLoading = false,
    this.isEmpty = false,
    this.onSend,
    this.onStop,
    this.onAddAttachment,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (onAddAttachment != null)
          _CircleButton(
            icon: Icons.add,
            onPressed: onAddAttachment,
          ),
        const SizedBox(width: 8),
        _CircleButton(
          icon: isLoading ? Icons.stop : Icons.arrow_upward,
          onPressed: isLoading ? onStop : (isEmpty ? null : onSend),
          isActive: !isEmpty && !isLoading,
          isDestructive: isLoading,
        ),
      ],
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isActive;
  final bool isDestructive;

  const _CircleButton({
    required this.icon,
    this.onPressed,
    this.isActive = false,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null;

    Color getBackgroundColor() {
      if (isDisabled) return theme.colorScheme.surfaceContainerHigh;
      if (isDestructive) return theme.colorScheme.errorContainer;
      if (isActive) return theme.colorScheme.primary;
      return theme.colorScheme.surfaceContainerHigh;
    }

    Color getIconColor() {
      if (isDisabled) return theme.colorScheme.onSurface.withValues(alpha: 0.38);
      if (isDestructive) return theme.colorScheme.onErrorContainer;
      if (isActive) return theme.colorScheme.onPrimary;
      return theme.colorScheme.onSurfaceVariant;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: getBackgroundColor(),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: getIconColor()),
        ),
      ),
    );
  }
}
