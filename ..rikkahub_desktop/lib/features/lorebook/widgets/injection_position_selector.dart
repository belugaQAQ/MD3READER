import 'package:flutter/material.dart';
import '../models/lorebook_model.dart';

class InjectionPositionSelector extends StatelessWidget {
  final InjectionPosition value;
  final ValueChanged<InjectionPosition> onChanged;

  const InjectionPositionSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Injection Position', style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: InjectionPosition.values.map((position) {
            final isSelected = value == position;
            final (icon, label, desc) = _getPositionInfo(position);
            return ChoiceChip(
              avatar: Icon(icon, size: 16),
              label: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: TextStyle(fontSize: 12)),
                  Text(desc, style: TextStyle(fontSize: 9, color: colorScheme.onSurfaceVariant)),
                ],
              ),
              selected: isSelected,
              onSelected: (_) => onChanged(position),
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              side: isSelected
                  ? BorderSide(color: colorScheme.primary, width: 1.5)
                  : BorderSide(color: colorScheme.outlineVariant.withOpacity(0.3)),
              selectedColor: colorScheme.primaryContainer,
            );
          }).toList(),
        ),
      ],
    );
  }

  (IconData, String, String) _getPositionInfo(InjectionPosition position) {
    return switch (position) {
      InjectionPosition.beforeSystemPrompt => (Icons.arrow_upward, 'Before System', 'Injected before system prompt'),
      InjectionPosition.afterSystemPrompt => (Icons.arrow_downward, 'After System', 'Injected after system prompt'),
      InjectionPosition.topOfChat => (Icons.vertical_align_top, 'Top of Chat', 'At the beginning of messages'),
      InjectionPosition.bottomOfChat => (Icons.vertical_align_bottom, 'Bottom of Chat', 'At the end of messages'),
      InjectionPosition.atDepth => (Icons.layers, 'At Depth', 'At specific message depth'),
    };
  }
}
