import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/colors.dart';
import '../models/tts_provider_setting.dart';
import '../models/tts_state.dart';
import '../models/tts_voice.dart';
import '../providers/tts_factory.dart';
import '../providers/tts_provider.dart';
import '../services/tts_service.dart';
import 'tts_player_widget.dart';
import 'voice_selector.dart';

class TtsSettingsPage extends ConsumerStatefulWidget {
  const TtsSettingsPage({super.key});

  @override
  ConsumerState<TtsSettingsPage> createState() => _TtsSettingsPageState();
}

class _TtsSettingsPageState extends ConsumerState<TtsSettingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text-to-Speech'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Settings'),
            Tab(text: 'Test'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSettingsTab(context),
          _buildTestTab(context),
        ],
      ),
    );
  }

  Widget _buildSettingsTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildProviderSelector(context),
        const SizedBox(height: 24),
        _buildApiKeyField(context),
        const SizedBox(height: 24),
        _buildApiUrlField(context),
        const SizedBox(height: 24),
        _buildVoiceSection(context),
        const SizedBox(height: 24),
        _buildSpeedSlider(context),
        const SizedBox(height: 24),
        _buildFormatSelector(context),
        const SizedBox(height: 24),
        _buildTestConnectionButton(context),
      ],
    );
  }

  Widget _buildTestTab(BuildContext context) {
    final setting = ref.watch(currentTtsSettingProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            maxLines: 5,
            minLines: 3,
            decoration: InputDecoration(
              labelText: 'Text to speak',
              hintText: 'Enter some text to test speech synthesis...',
              alignLabelWithHint: true,
              border: const OutlineInputBorder(),
            ),
            onChanged: (v) =>
                ref.read(testTextProvider.notifier).state = v,
          ),
          const SizedBox(height: 16),
          TtsPlayerWidget(
            text: ref.watch(testTextProvider),
            setting: setting,
            initialVoice: ref.watch(selectedVoiceProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderSelector(BuildContext context) {
    final theme = Theme.of(context);
    final currentType = ref.watch(currentTtsTypeProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Provider', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<TtsProviderType>(
          segments: TtsFactory.allTypes.map((type) {
            return ButtonSegment<TtsProviderType>(
              value: type,
              label: Text(TtsFactory.displayName(type)),
              tooltip: TtsFactory.description(type),
            );
          }).toList(),
          selected: {currentType},
          onSelectionChanged: (s) {
            ref.read(currentTtsTypeProvider.notifier).state = s.first;
            _loadVoices(s.first);
          },
          showSelectedIcon: true,
        ),
      ],
    );
  }

  Widget _buildApiKeyField(BuildContext context) {
    final theme = Theme.of(context);
    final currentType = ref.watch(currentTtsTypeProvider);
    final setting = ref.watch(currentTtsSettingProvider);

    if (!TtsFactory.requiresApiKey(currentType)) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('API Key', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          obscureText: true,
          controller: TextEditingController(text: setting.apiKey)
            ..selection = TextSelection.fromPosition(
              TextPosition(offset: setting.apiKey.length),
            ),
          decoration: const InputDecoration(
            hintText: 'Enter your API key',
            prefixIcon: Icon(Icons.key_outlined),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            ref.read(currentTtsSettingProvider.notifier).updateWith(
                  apiKey: value,
                );
          },
        ),
      ],
    );
  }

  Widget _buildApiUrlField(BuildContext context) {
    final theme = Theme.of(context);
    final currentType = ref.watch(currentTtsTypeProvider);
    final setting = ref.watch(currentTtsSettingProvider);

    if (currentType == TtsProviderType.system) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('API URL', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: TextEditingController(text: setting.apiUrl)
            ..selection = TextSelection.fromPosition(
              TextPosition(offset: setting.apiUrl.length),
            ),
          decoration: InputDecoration(
            hintText: currentType == TtsProviderType.openai
                ? 'https://api.openai.com/v1'
                : 'https://texttospeech.googleapis.com/v1',
            prefixIcon: const Icon(Icons.link_outlined),
            border: const OutlineInputBorder(),
          ),
          onChanged: (value) {
            ref.read(currentTtsSettingProvider.notifier).updateWith(
                  apiUrl: value,
                );
          },
        ),
      ],
    );
  }

  Widget _buildVoiceSection(BuildContext context) {
    final theme = Theme.of(context);
    final voicesAsync = ref.watch(voicesProvider);
    final selectedVoice = ref.watch(selectedVoiceProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Voice', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        voicesAsync.when(
          data: (voices) => VoiceSelector(
            voices: voices,
            selectedVoice: selectedVoice,
            onSelected: (v) {
              ref.read(selectedVoiceProvider.notifier).state = v;
            },
          ),
          loading: () => VoiceSelector(
            voices: [],
            isLoading: true,
            onSelected: (_) {},
          ),
          error: (e, _) => Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.error.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
              color: AppColors.error.withValues(alpha: 0.05),
            ),
            child: Text(
              'Failed to load voices: $e',
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpeedSlider(BuildContext context) {
    final theme = Theme.of(context);
    final setting = ref.watch(currentTtsSettingProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Speed', style: theme.textTheme.titleMedium),
            Text(
              '${setting.speed.toStringAsFixed(2)}x',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: setting.speed.clamp(0.25, 4.0),
          min: 0.25,
          max: 4.0,
          divisions: 15,
          label: '${setting.speed.toStringAsFixed(2)}x',
          onChanged: (v) {
            ref.read(currentTtsSettingProvider.notifier).updateWith(speed: v);
          },
        ),
      ],
    );
  }

  Widget _buildFormatSelector(BuildContext context) {
    final theme = Theme.of(context);
    final currentType = ref.watch(currentTtsTypeProvider);
    final setting = ref.watch(currentTtsSettingProvider);

    if (currentType == TtsProviderType.system) return const SizedBox.shrink();

    final formats = currentType == TtsProviderType.openai
        ? ['mp3', 'opus', 'aac', 'flac', 'wav']
        : ['mp3'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Output Format', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: formats.map((f) {
            final isSelected = setting.format == f;
            return ChoiceChip(
              label: Text(f.toUpperCase()),
              selected: isSelected,
              onSelected: (_) {
                ref.read(currentTtsSettingProvider.notifier).updateWith(
                      format: f,
                    );
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTestConnectionButton(BuildContext context) {
    final isTesting = ref.watch(isTestingConnectionProvider);

    return FilledButton.tonal(
      onPressed: isTesting ? null : _testConnection,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isTesting)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            const Icon(Icons.wifi_tethering_outlined, size: 18),
          const SizedBox(width: 8),
          Text(isTesting ? 'Testing...' : 'Test Connection'),
        ],
      ),
    );
  }

  Future<void> _loadVoices(TtsProviderType type) async {
    ref.invalidate(voicesProvider);
    ref.read(selectedVoiceProvider.notifier).state = null;
  }

  Future<void> _testConnection() async {
    ref.read(isTestingConnectionProvider.notifier).state = true;

    try {
      final setting = ref.read(currentTtsSettingProvider);
      final provider = TtsFactory.createFromSetting(setting);
      final success = await provider.testConnection(setting);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Connection successful!' : 'Connection failed.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      ref.read(isTestingConnectionProvider.notifier).state = false;
    }
  }
}
