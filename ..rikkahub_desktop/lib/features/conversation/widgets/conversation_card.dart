import 'package:flutter/material.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/conversation.dart';
import '../../../services/ai/models/ai_models.dart';

class ConversationCard extends StatefulWidget {
  final Conversation conversation;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final ValueChanged<String>? onTitleChanged;
  final bool isSelected;

  const ConversationCard({
    super.key,
    required this.conversation,
    this.onTap,
    this.onLongPress,
    this.onTitleChanged,
    this.isSelected = false,
  });

  @override
  State<ConversationCard> createState() => _ConversationCardState();
}

class _ConversationCardState extends State<ConversationCard> {
  bool _isHovered = false;
  bool _isEditing = false;
  late TextEditingController _titleController;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.conversation.title);
  }

  @override
  void didUpdateWidget(ConversationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.conversation.title != widget.conversation.title) {
      _titleController.text = widget.conversation.title;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _startEditing() {
    setState(() => _isEditing = true);
    _titleController.text = widget.conversation.title;
    _focusNode.requestFocus();
    _titleController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _titleController.text.length,
    );
  }

  void _finishEditing() {
    if (_titleController.text.trim().isNotEmpty &&
        _titleController.text.trim() != widget.conversation.title) {
      widget.onTitleChanged?.call(_titleController.text.trim());
    }
    setState(() => _isEditing = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? colorScheme.primaryContainer.withOpacity(0.5)
              : _isHovered
                  ? colorScheme.surfaceContainerHighest
                  : colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isSelected
                ? colorScheme.primary.withOpacity(0.3)
                : _isHovered
                    ? colorScheme.outlineVariant
                    : Colors.transparent,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            onLongPress: widget.onLongPress,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _isEditing
                            ? TextField(
                                controller: _titleController,
                                focusNode: _focusNode,
                                style: theme.textTheme.titleMedium,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 0,
                                    vertical: 4,
                                ),
                                  isDense: true,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                onSubmitted: (_) => _finishEditing(),
                                onEditingComplete: () => _finishEditing(),
                              )
                            : GestureDetector(
                                onTap: _startEditing,
                                child: Text(
                                  widget.conversation.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                      ),
                      if (widget.conversation.isPinned)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Icon(
                            Icons.push_pin,
                            size: 16,
                            color: colorScheme.primary,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _buildPreview(theme),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Formatters.formatRelativeTime(
                          widget.conversation.updatedAt ?? DateTime.now(),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                      if (widget.conversation.messages.isNotEmpty)
                        _buildMessageCountBadge(colorScheme),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreview(ThemeData theme) {
    final lastNode = widget.conversation.messages.lastOrNull;
    String previewText = '';
    if (lastNode != null && lastNode.messages.isNotEmpty) {
      final msg = lastNode.messages[lastNode.selectIndex.clamp(
        0,
        lastNode.messages.length - 1,
      )];
      previewText = msg.parts
          .whereType<TextPart>()
          .map((e) => e.content)
          .join('\n');
    }
    if (previewText.isEmpty) return const SizedBox.shrink();

    return Text(
      previewText,
      style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildMessageCountBadge(ColorScheme colorScheme) {
    int totalCount = 0;
    for (final node in widget.conversation.messages) {
      if (node.messages.isNotEmpty) {
        totalCount++;
      }
    }
    if (totalCount == 0) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$totalCount messages',
        style: TextStyle(
          fontSize: 11,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
