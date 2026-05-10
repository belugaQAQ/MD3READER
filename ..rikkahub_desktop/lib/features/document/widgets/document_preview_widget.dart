import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/document_model.dart';

class DocumentPreviewWidget extends ConsumerWidget {
  final ParsedDocument document;

  const DocumentPreviewWidget({super.key, required this.document});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(_getMimeTypeIcon(document.mimeType), color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    document.fileName,
                    style: theme.textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildPageCountBadge(colorScheme, theme),
              ],
            ),
            const SizedBox(height: 8),
            _buildWordCountText(colorScheme, theme),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Flexible(
              child: SizedBox(
                height: 200,
                child: SingleChildScrollView(
                  child: SelectableText(
                    document.textContent,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageCountBadge(ColorScheme colorScheme, ThemeData theme) {
    if (document.pageCount == null) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '${document.pageCount} pages',
        style: theme.textTheme.labelSmall?.copyWith(
          color: colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  Widget _buildWordCountText(ColorScheme colorScheme, ThemeData theme) {
    if (document.wordCount == null) {
      return const SizedBox.shrink();
    }
    return Text(
      '${document.wordCount} words',
      style: theme.textTheme.bodySmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }

  IconData _getMimeTypeIcon(String mimeType) {
    if (mimeType.contains('pdf')) return Icons.picture_as_pdf;
    if (mimeType.contains('word')) return Icons.description;
    if (mimeType.contains('presentation')) return Icons.slideshow;
    return Icons.insert_drive_file;
  }
}
