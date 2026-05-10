import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/reader_config.dart';
import '../providers/settings_provider.dart';

class ReaderSettingsPage extends ConsumerWidget {
  const ReaderSettingsPage({super.key});

  static const _animationLabels = {
    PageAnimationType.simulation: '仿真',
    PageAnimationType.cover: '覆盖',
    PageAnimationType.slide: '滑动',
    PageAnimationType.scroll: '滚动',
    PageAnimationType.fade: '淡入淡出',
    PageAnimationType.none: '无',
  };

  static const _themePresetLabels = {
    ReaderThemePreset.light: '亮色',
    ReaderThemePreset.green: '护眼',
    ReaderThemePreset.parchment: '羊皮纸',
    ReaderThemePreset.grayDark: '灰暗',
    ReaderThemePreset.black: '纯黑',
    ReaderThemePreset.custom: '自定义',
  };

  static const _themePresetColors = {
    ReaderThemePreset.light: Color(0xFFFFFFFF),
    ReaderThemePreset.green: Color(0xFFC7EDCC),
    ReaderThemePreset.parchment: Color(0xFFF5DEB3),
    ReaderThemePreset.grayDark: Color(0xFF333333),
    ReaderThemePreset.black: Color(0xFF000000),
    ReaderThemePreset.custom: Color(0xFF6750A4),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(readerConfigProvider);
    final notifier = ref.read(readerConfigProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('阅读设置')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          // Font size
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Text('字体大小', style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                Text(
                  config.fontSize.toStringAsFixed(0),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colorScheme.primary,
                      ),
                ),
              ],
            ),
          ),
          Slider(
            value: config.fontSize,
            min: 12,
            max: 36,
            divisions: 24,
            label: config.fontSize.toStringAsFixed(0),
            onChanged: (value) => notifier.updateFontSize(value),
          ),

          // Line height
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                Text('行距', style: Theme.of(context).textTheme.titleSmall),
                const Spacer(),
                Text(
                  config.lineHeight.toStringAsFixed(1),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colorScheme.primary,
                      ),
                ),
              ],
            ),
          ),
          Slider(
            value: config.lineHeight,
            min: 1.0,
            max: 3.0,
            divisions: 20,
            label: config.lineHeight.toStringAsFixed(1),
            onChanged: (value) => notifier.updateLineHeight(value),
          ),

          const SizedBox(height: 16),

          // Page animation
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('翻页动画', style: Theme.of(context).textTheme.titleSmall),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: PageAnimationType.values.map((type) {
                return ChoiceChip(
                  label: Text(_animationLabels[type]!),
                  selected: config.pageAnimation == type,
                  onSelected: (_) => notifier.updatePageAnimation(type),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 24),

          // Reader theme
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('阅读主题', style: Theme.of(context).textTheme.titleSmall),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: ReaderThemePreset.values.map((preset) {
                final isSelected = config.themePreset == preset;
                final color = _themePresetColors[preset]!;
                return GestureDetector(
                  onTap: () => notifier.updateThemePreset(preset),
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(
                                  color: colorScheme.primary,
                                  width: 3,
                                )
                              : null,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: isSelected
                            ? Icon(
                                Icons.check,
                                color: preset == ReaderThemePreset.light ||
                                        preset == ReaderThemePreset.green ||
                                        preset == ReaderThemePreset.parchment
                                    ? Colors.black
                                    : Colors.white,
                              )
                            : null,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _themePresetLabels[preset]!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
