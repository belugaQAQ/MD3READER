import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../data/models/provider_setting.dart';

class ModelSelector extends StatelessWidget {
  final ModelConfig? currentModel;
  final List<ModelConfig> availableModels;
  final void Function(ModelConfig)? onModelChanged;
  final bool onlyIcon;

  const ModelSelector({
    super.key,
    this.currentModel,
    this.availableModels = const [],
    this.onModelChanged,
    this.onlyIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (availableModels.isEmpty) {
      return const SizedBox.shrink();
    }

    return PopupMenuButton<ModelConfig>(
      enabled: availableModels.isNotEmpty && onModelChanged != null,
      onSelected: onModelChanged,
      itemBuilder: (context) => availableModels.map((model) {
        final isSelected = model.id == currentModel?.id;
        return PopupMenuItem<ModelConfig>(
          value: model,
          child: Row(
            children: [
              Icon(
                _getModelIcon(model),
                size: 18,
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  model.displayName,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : null,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : null,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
            ],
          ),
        );
      }).toList(),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.5),
            ),
            child: Icon(
              Icons.smart_toy_outlined,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  IconData _getModelIcon(ModelConfig model) {
    if (model.abilities.contains(ModelAbility.reasoning)) {
      return Icons.psychology;
    }
    if (model.abilities.contains(ModelAbility.tool)) {
      return Icons.build;
    }
    return Icons.chat_bubble_outline;
  }
}
