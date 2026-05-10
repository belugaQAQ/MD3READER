import 'package:flutter/material.dart';

class SendButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEmpty;

  const SendButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    this.isEmpty = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = !isEmpty && !isLoading;

    return AnimatedOpacity(
      opacity: isEnabled ? 1.0 : 0.4,
      duration: const Duration(milliseconds: 200),
      child: IconButton(
        onPressed: isEnabled ? onPressed : null,
        icon: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: theme.colorScheme.onPrimary,
                ),
              )
            : Icon(Icons.send_rounded, size: 22,
                color: theme.colorScheme.onPrimary),
        tooltip: '发送消息',
        style: IconButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          disabledBackgroundColor: theme.colorScheme.outline.withValues(alpha: 0.38),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          minimumSize: const Size(40, 40),
          maximumSize: const Size(40, 40),
        ),
      ),
    );
  }
}
