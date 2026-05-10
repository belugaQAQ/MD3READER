import 'package:flutter/material.dart';
import '../../../data/models/provider_setting.dart';

class ModelTypeTag extends StatelessWidget {
  final ModelType type;

  const ModelTypeTag({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (label, color) = switch (type) {
      ModelType.chat => ('聊天', colorScheme.primaryContainer),
      ModelType.embedding => ('嵌入', colorScheme.tertiaryContainer),
      ModelType.image => ('图像', colorScheme.secondaryContainer),
    };
    final textColor = switch (type) {
      ModelType.chat => colorScheme.onPrimaryContainer,
      ModelType.embedding => colorScheme.onTertiaryContainer,
      ModelType.image => colorScheme.onSecondaryContainer,
    };

    return _Tag(label: label, color: color, textColor: textColor);
  }
}

class ModelModalityTag extends StatelessWidget {
  final List<Modality> inputModalities;
  final List<Modality> outputModalities;

  const ModelModalityTag({
    super.key,
    required this.inputModalities,
    required this.outputModalities,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...inputModalities.map((m) => _ModalityIcon(modality: m)),
          Icon(
            Icons.arrow_forward_rounded,
            size: 12,
            color: colorScheme.onSurfaceVariant,
          ),
          ...outputModalities.map((m) => _ModalityIcon(modality: m)),
        ],
      ),
    );
  }
}

class _ModalityIcon extends StatelessWidget {
  final Modality modality;

  const _ModalityIcon({required this.modality});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final icon = switch (modality) {
      Modality.text => Icons.text_fields_rounded,
      Modality.image => Icons.image_rounded,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1),
      child: Icon(icon, size: 12, color: colorScheme.onSurfaceVariant),
    );
  }
}

class ModelAbilityTag extends StatelessWidget {
  final List<ModelAbility> abilities;

  const ModelAbilityTag({super.key, required this.abilities});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: abilities.map((ability) {
        return switch (ability) {
          ModelAbility.tool => const _AbilityTag(
              icon: Icons.build_rounded,
              label: '工具',
              type: _AbilityTagType.warning,
            ),
          ModelAbility.reasoning => const _AbilityTag(
              icon: Icons.psychology_rounded,
              label: '推理',
              type: _AbilityTagType.info,
            ),
        };
      }).toList(),
    );
  }
}

enum _AbilityTagType { info, warning }

class _AbilityTag extends StatelessWidget {
  final IconData icon;
  final String label;
  final _AbilityTagType type;

  const _AbilityTag({
    required this.icon,
    required this.label,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (color, textColor) = switch (type) {
      _AbilityTagType.info => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer
        ),
      _AbilityTagType.warning => (
          colorScheme.tertiaryContainer,
          colorScheme.onTertiaryContainer
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const _Tag({
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
