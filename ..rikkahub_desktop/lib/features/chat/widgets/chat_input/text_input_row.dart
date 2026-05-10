import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';

class TextInputRow extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final KeyEventResult Function(KeyEvent)? onKey;
  final bool isLoading;
  final bool isEditing;
  final VoidCallback? onCancelEdit;
  final VoidCallback? onToggleFullScreen;
  final bool showFullScreenButton;

  const TextInputRow({
    super.key,
    required this.controller,
    required this.focusNode,
    this.onKey,
    this.isLoading = false,
    this.isEditing = false,
    this.onCancelEdit,
    this.onToggleFullScreen,
    this.showFullScreenButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isEditing) _buildEditingIndicator(theme),
        _buildTextField(context, theme),
      ],
    );
  }

  Widget _buildEditingIndicator(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text(
            '编辑中',
            style: AppTextStyles.bodySmall,
          ),
          const Spacer(),
          GestureDetector(
            onTap: onCancelEdit,
            child: Icon(
              Icons.close,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(BuildContext context, ThemeData theme) {
    return KeyboardListener(
      focusNode: FocusNode(),
      onKeyEvent: onKey,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        maxLines: 5,
        minLines: 1,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        style: AppTextStyles.bodyLarge.copyWith(height: 1.5),
        decoration: InputDecoration(
          hintText: '输入消息...',
          hintStyle: AppTextStyles.bodyMedium.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.6),
          isDense: true,
        ),
      ),
    );
  }
}
