import 'package:flutter/material.dart';
import '../models/lorebook_model.dart';

class LorebookEntryCard extends StatefulWidget {
  final LorebookEntry entry;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const LorebookEntryCard({
    super.key,
    required this.entry,
    required this.index,
    required this.onTap,
    required this.onDelete,
  });

  @override
  State<LorebookEntryCard> createState() => _LorebookEntryCardState();
}

class _LorebookEntryCardState extends State<LorebookEntryCard> {
  bool _isHovered = false;
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final entry = widget.entry;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isHovered ? colorScheme.surfaceContainerHighest : colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _isHovered ? colorScheme.outlineVariant : colorScheme.outlineVariant.withOpacity(0.2),
              width: 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: _getTriggerColor(colorScheme).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${widget.index + 1}',
                        style: theme.textTheme.labelLarge?.copyWith(
                              color: _getTriggerColor(colorScheme),
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  entry.comment ?? 'Entry #${widget.index + 1}',
                                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          _buildTriggerSummary(entry, theme, colorScheme),
                        ],
                      ),
                    ),
                    _buildPositionBadge(position: entry.position, colorScheme: colorScheme),
                    const SizedBox(width: 8),
                    if (entry.alwaysActive)
                      _buildBadge('Always Active', colorScheme.primary, colorScheme),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: widget.onDelete,
                      icon: Icon(Icons.delete_outline, size: 18, color: Colors.red[400]),
                      tooltip: 'Delete Entry',
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                if (_isExpanded) ...[
                  const SizedBox(height: 10),
                  Divider(color: colorScheme.outlineVariant.withOpacity(0.2)),
                  const SizedBox(height: 8),
                  _buildExpandedContent(entry, theme, colorScheme),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTriggerSummary(LorebookEntry entry, ThemeData theme, ColorScheme colorScheme) {
    if (entry.alwaysActive) {
      return Text(
        'Always active - no trigger conditions',
        style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
      );
    }
    if (entry.useRegex && entry.regexPattern != null) {
      return Text(
        'Regex: ${entry.regexPattern}',
        style: theme.textTheme.bodySmall?.copyWith(
              fontFamily: 'monospace',
              color: colorScheme.tertiary,
            ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
    if (entry.keywords.isNotEmpty) {
      return Wrap(
        spacing: 4,
        runSpacing: 2,
        children: [
          ...entry.keywords.take(4).map((kw) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(kw, style: TextStyle(fontSize: 11, color: colorScheme.primary)),
          );
        }),
        if (entry.keywords.length > 4)
          Text('+${entry.keywords.length - 4}', style: TextStyle(fontSize: 11, color: colorScheme.onSurfaceVariant)),
      ],
      );
    }
    return Text(
      'No triggers set',
      style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontStyle: FontStyle.italic,
          ),
    );
  }

  Color _getTriggerColor(ColorScheme colorScheme) {
    if (widget.entry.alwaysActive) return colorScheme.tertiary;
    if (widget.entry.useRegex) return colorScheme.secondary;
    return colorScheme.primary;
  }

  Widget _buildPositionBadge({required InjectionPosition position, required ColorScheme colorScheme}) {
    final label = switch (position) {
      InjectionPosition.beforeSystemPrompt => 'Before Sys',
      InjectionPosition.afterSystemPrompt => 'After Sys',
      InjectionPosition.topOfChat => 'Top Chat',
      InjectionPosition.bottomOfChat => 'Bottom Chat',
      InjectionPosition.atDepth => 'At Depth',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, color: colorScheme.tertiary)),
    );
  }

  Widget _buildBadge(String label, Color textColor, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: textColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, color: textColor, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildExpandedContent(LorebookEntry entry, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Content Preview:',
          style: theme.textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.2)),
          ),
          child: SelectableText(
            entry.content.length > 200 ? '${entry.content.substring(0, 200)}...' : entry.content,
            style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildInfoItem('Priority', '${entry.priority}', colorScheme),
            const SizedBox(width: 16),
            _buildInfoItem('Scan Depth', '${entry.scanDepth}', colorScheme),
            const SizedBox(width: 16),
            _buildInfoItem('Case Sensitive', entry.caseSensitive ? 'Yes' : 'No', colorScheme),
            if (entry.depth != null) ...[
              const SizedBox(width: 16),
              _buildInfoItem('Depth', '${entry.depth}', colorScheme),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildInfoItem(String label, String value, ColorScheme colorScheme) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: TextStyle(fontSize: 11, color: colorScheme.onSurfaceVariant),
          ),
          TextSpan(
            text: value,
            style: TextStyle(fontSize: 11, color: colorScheme.onSurface, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
