import 'package:flutter/material.dart';
import '../engine/models/book_content.dart';
import '../engine/models/chapter.dart';

class ReaderTocDrawer extends StatelessWidget {
  final List<TocItem> toc;
  final List<Chapter> chapters;
  final int currentChapter;
  final ValueChanged<int> onChapterTap;

  const ReaderTocDrawer({
    super.key,
    required this.toc,
    required this.chapters,
    required this.currentChapter,
    required this.onChapterTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    Icons.list,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '目录',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '共 ${chapters.length} 章',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _buildTocList(context, toc, 0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTocList(BuildContext context, List<TocItem> items, int depth) {
    final theme = Theme.of(context);

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isCurrent = item.chapterIndex == currentChapter;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.only(
                left: 16.0 + depth * 16.0,
                right: 16,
              ),
              selected: isCurrent,
              selectedTileColor: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              title: Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isCurrent
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                  fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              trailing: isCurrent
                  ? Icon(
                      Icons.play_arrow,
                      size: 16,
                      color: theme.colorScheme.primary,
                    )
                  : null,
              onTap: () => onChapterTap(item.chapterIndex),
            ),
            if (item.children.isNotEmpty)
              _buildTocList(context, item.children, depth + 1),
          ],
        );
      },
    );
  }
}
