import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tts_voice.dart';

class VoiceSelector extends ConsumerWidget {
  final List<TtsVoice> voices;
  final TtsVoice? selectedVoice;
  final ValueChanged<TtsVoice?> onSelected;
  final bool isLoading;

  const VoiceSelector({
    super.key,
    required this.voices,
    this.selectedVoice,
    required this.onSelected,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Voice',
          style: theme.textTheme.titleSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        if (isLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          )
        else if (voices.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'No voices available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: voices.map((voice) {
              final isSelected = selectedVoice?.id == voice.id;
              return ChoiceChip(
                label: Text(_voiceLabel(voice)),
                selected: isSelected,
                onSelected: (_) => onSelected(isSelected ? null : voice),
                selectedColor: colorScheme.primaryContainer,
                labelStyle: TextStyle(
                  color: isSelected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurface,
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  String _voiceLabel(TtsVoice voice) {
    final genderIcon = switch (voice.gender) {
      VoiceGender.male => '♂',
      VoiceGender.female => '♀',
      VoiceGender.neutral => '',
    };
    final neuralBadge = voice.isNeural ? ' ★' : '';
    return '$genderIcon ${voice.name}$neuralBadge';
  }
}
