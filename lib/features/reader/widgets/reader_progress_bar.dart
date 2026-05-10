import 'package:flutter/material.dart';
import '../providers/reader_provider.dart';

/// 阅读进度条
class ReaderProgressBar extends StatelessWidget {
  final ReaderState state;

  const ReaderProgressBar({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = _calculateProgress();
    final chapterName = state.currentChapterData?.title ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 进度条
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
              minHeight: 2,
            ),
          ),
          const SizedBox(height: 4),
          // 进度文本
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  chapterName,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(1)}%',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 计算阅读进度 (0.0 - 1.0)
  double _calculateProgress() {
    if (state.content == null || state.content!.chapters.isEmpty) return 0.0;
    final total = state.content!.chapters.length;
    if (total <= 1) return 1.0;
    return state.currentChapter / (total - 1);
  }
}
