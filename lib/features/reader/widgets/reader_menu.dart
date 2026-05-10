import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/reader_provider.dart';

/// 阅读器覆盖菜单
class ReaderMenu extends ConsumerWidget {
  final VoidCallback onBack;
  final VoidCallback onToc;
  final VoidCallback onSettings;
  final VoidCallback onPreviousChapter;
  final VoidCallback onNextChapter;
  final VoidCallback onBookmark;

  const ReaderMenu({
    super.key,
    required this.onBack,
    required this.onToc,
    required this.onSettings,
    required this.onPreviousChapter,
    required this.onNextChapter,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(readerProvider);
    final theme = Theme.of(context);
    final surfaceColor = theme.colorScheme.surface.withValues(alpha: 0.95);

    return Container(
      color: Colors.black26,
      child: Column(
        children: [
          // 顶部栏
          Container(
            color: surfaceColor,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
            ),
            child: Column(
              children: [
                _TopBar(
                  state: state,
                  onBack: onBack,
                  onToc: onToc,
                  onSettings: onSettings,
                  onBookmark: onBookmark,
                ),
              ],
            ),
          ),

          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => ref.read(readerProvider.notifier).hideMenu(),
              child: const SizedBox.expand(),
            ),
          ),

          // 底部栏
          Container(
            color: surfaceColor,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: _BottomBar(
              state: state,
              onPreviousChapter: onPreviousChapter,
              onNextChapter: onNextChapter,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final ReaderState state;
  final VoidCallback onBack;
  final VoidCallback onToc;
  final VoidCallback onSettings;
  final VoidCallback onBookmark;

  const _TopBar({
    required this.state,
    required this.onBack,
    required this.onToc,
    required this.onSettings,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          // 返回按钮
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onBack,
            tooltip: '返回',
          ),
          // 书名和章节名
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.content?.title ?? '',
                  style: theme.textTheme.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (state.currentChapterData != null)
                  Text(
                    state.currentChapterData!.title,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          // 书签按钮
          IconButton(
            icon: const Icon(Icons.bookmark_add_outlined),
            onPressed: onBookmark,
            tooltip: '添加书签',
          ),
          // 目录按钮
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: onToc,
            tooltip: '目录',
          ),
          // 设置按钮
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: onSettings,
            tooltip: '设置',
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final ReaderState state;
  final VoidCallback onPreviousChapter;
  final VoidCallback onNextChapter;

  const _BottomBar({
    required this.state,
    required this.onPreviousChapter,
    required this.onNextChapter,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // 上一章按钮
          TextButton.icon(
            onPressed: state.hasPreviousChapter ? onPreviousChapter : null,
            icon: const Icon(Icons.skip_previous, size: 20),
            label: const Text('上一章'),
          ),
          const Spacer(),
          // 章节信息
          Text(
            '${state.currentChapter + 1} / ${state.totalChapters}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          // 下一章按钮
          TextButton.icon(
            onPressed: state.hasNextChapter ? onNextChapter : null,
            icon: const Icon(Icons.skip_next, size: 20),
            label: const Text('下一章'),
            iconAlignment: IconAlignment.end,
          ),
        ],
      ),
    );
  }
}
