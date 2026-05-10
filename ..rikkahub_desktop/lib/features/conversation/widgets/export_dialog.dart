import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/conversation.dart';
import '../services/conversation_exporter.dart';

enum ExportFormat { json, markdown, text }

class ExportDialog extends ConsumerStatefulWidget {
  final Conversation conversation;
  final List<MessageNode> messageNodes;

  const ExportDialog({
    super.key,
    required this.conversation,
    required this.messageNodes,
  });

  static Future<void> show(
    BuildContext context, {
    required Conversation conversation,
    required List<MessageNode> messageNodes,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => ExportDialog(
        conversation: conversation,
        messageNodes: messageNodes,
      ),
    );
  }

  @override
  ConsumerState<ExportDialog> createState() => _ExportDialogState();
}

class _ExportDialogState extends ConsumerState<ExportDialog> {
  ExportFormat _selectedFormat = ExportFormat.markdown;
  bool _isExporting = false;
  String? _savedPath;
  String? _error;

  String get _formatExtension {
    switch (_selectedFormat) {
      case ExportFormat.json:
        return 'json';
      case ExportFormat.markdown:
        return 'md';
      case ExportFormat.text:
        return 'txt';
    }
  }

  String get _formatLabel {
    switch (_selectedFormat) {
      case ExportFormat.json:
        return 'JSON (Full data)';
      case ExportFormat.markdown:
        return 'Markdown (Readable)';
      case ExportFormat.text:
        return 'Plain Text (Simple)';
    }
  }

  Future<void> _export() async {
    setState(() {
      _isExporting = true;
      _error = null;
      _savedPath = null;
    });

    try {
      String content;
      switch (_selectedFormat) {
        case ExportFormat.json:
          content = ConversationExporter.exportToJson(
            widget.conversation,
            widget.messageNodes,
          );
          break;
        case ExportFormat.markdown:
          content = ConversationExporter.exportToMarkdown(
            widget.conversation,
            widget.messageNodes,
          );
          break;
        case ExportFormat.text:
          content = ConversationExporter.exportToText(
            widget.conversation,
            widget.messageNodes,
          );
          break;
      }

      final path = await ConversationExporter.saveToFile(content, _formatExtension);
      if (path.isEmpty) {
        setState(() {
          _isExporting = false;
        });
        if (mounted) Navigator.of(context).pop();
        return;
      }

      setState(() {
        _isExporting = false;
        _savedPath = path;
      });
    } catch (e) {
      setState(() {
        _isExporting = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.file_download_outlined),
          const SizedBox(width: 12),
          const Text('Export Conversation'),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.chat_bubble_outline, size: 16, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.conversation.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${widget.messageNodes.length} messages',
                          style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Format', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            ...ExportFormat.values.map((format) => _buildFormatOption(format, colorScheme)),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, size: 16, color: colorScheme.error),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_error!, style: TextStyle(fontSize: 12, color: colorScheme.error))),
                  ],
                ),
              ),
            ],
            if (_savedPath != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle_outline, size: 16, color: colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Saved to: $_savedPath',
                        style: TextStyle(fontSize: 12, color: colorScheme.primary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: _isExporting ? null : _export,
          icon: _isExporting
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: colorScheme.onPrimary),
                )
              : const Icon(Icons.save_alt, size: 18),
          label: Text(_isExporting ? 'Exporting...' : 'Export'),
        ),
      ],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget _buildFormatOption(ExportFormat format, ColorScheme colorScheme) {
    final isSelected = format == _selectedFormat;
    final description = switch (format) {
      ExportFormat.json => 'Complete data with all metadata',
      ExportFormat.markdown => 'Formatted with headers and styling',
      ExportFormat.text => 'Simple plain text format',
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _selectedFormat = format),
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: isSelected ? colorScheme.primaryContainer : colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? colorScheme.primary.withOpacity(0.4) : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Radio<ExportFormat>(
                  value: format,
                  groupValue: _selectedFormat,
                  onChanged: (_) => setState(() => _selectedFormat = format),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _getFormatLabel(format),
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 11,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '.${_getExtension(format)}',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'monospace',
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getFormatLabel(ExportFormat format) {
    switch (format) {
      case ExportFormat.json:
        return 'JSON';
      case ExportFormat.markdown:
        return 'Markdown';
      case ExportFormat.text:
        return 'Plain Text';
    }
  }

  String _getExtension(ExportFormat format) {
    switch (format) {
      case ExportFormat.json:
        return 'json';
      case ExportFormat.markdown:
        return 'md';
      case ExportFormat.text:
        return 'txt';
    }
  }
}
