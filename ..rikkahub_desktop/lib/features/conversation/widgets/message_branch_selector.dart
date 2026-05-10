import 'package:flutter/material.dart';
import '../../../data/models/conversation.dart';
import '../../../services/ai/models/ai_models.dart';

class MessageBranchSelector extends StatefulWidget {
  final MessageNode node;
  final ValueChanged<int> onBranchChanged;

  const MessageBranchSelector({
    super.key,
    required this.node,
    required this.onBranchChanged,
  });

  @override
  State<MessageBranchSelector> createState() => _MessageBranchSelectorState();
}

class _MessageBranchSelectorState extends State<MessageBranchSelector> {
  int get _currentIndex =>
      widget.node.selectIndex.clamp(0, (widget.node.messages.length - 1).clamp(0, 999));
  int get _totalBranches => widget.node.messages.length;

  void _goToPrevious() {
    if (_currentIndex > 0) {
      widget.onBranchChanged(_currentIndex - 1);
    }
  }

  void _goToNext() {
    if (_currentIndex < _totalBranches - 1) {
      widget.onBranchChanged(_currentIndex + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_totalBranches <= 1) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentMsg = widget.node.messages[_currentIndex];

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: _currentIndex > 0 ? _goToPrevious : null,
                  icon: const Icon(Icons.chevron_left, size: 18),
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  tooltip: 'Previous branch',
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Branch $_currentIndex + 1 of $_totalBranches',
                      style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed:
                      _currentIndex < _totalBranches - 1 ? _goToNext : null,
                  icon: const Icon(Icons.chevron_right, size: 18),
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  tooltip: 'Next branch',
                ),
              ],
            ),
          ),
          Divider(height: 1, color: colorScheme.outlineVariant.withOpacity(0.3)),
          _buildBranchPreview(currentMsg, theme, colorScheme),
        ],
      ),
    );
  }

  Widget _buildBranchPreview(UIMessage msg, ThemeData theme, ColorScheme colorScheme) {
    final previewText = msg.parts
        .whereType<TextPart>()
        .map((e) => e.content)
        .join('\n');
    if (previewText.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(
          '(Empty message)',
          style: theme.textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
                color: colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => _showBranchList(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(
          previewText,
          style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  void _showBranchList() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Select Branch',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _totalBranches,
                    itemBuilder: (context, index) {
                      final isSelected = index == _currentIndex;
                      final msg = widget.node.messages[index];
                      final msgText = msg.parts
                          .whereType<TextPart>()
                          .map((e) => e.content)
                          .join('\n');
                      final preview = msgText.isNotEmpty
                          ? msgText
                          : '(Empty message)';

                      return ListTile(
                        leading: CircleAvatar(
                          radius: 14,
                          backgroundColor: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : null,
                            ),
                          ),
                        ),
                        title: Text(
                          preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_circle,
                                color: Theme.of(context).colorScheme.primary,
                                size: 20,
                              )
                            : null,
                        selected: isSelected,
                        onTap: () {
                          widget.onBranchChanged(index);
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
