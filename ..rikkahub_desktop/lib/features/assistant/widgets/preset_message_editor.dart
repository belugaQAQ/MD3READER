import 'package:flutter/material.dart';
import '../../../services/ai/models/ai_models.dart';

class PresetMessageEditor extends StatefulWidget {
  final List<UIMessage> messages;
  final ValueChanged<List<UIMessage>> onChanged;

  const PresetMessageEditor({
    super.key,
    required this.messages,
    required this.onChanged,
  });

  @override
  State<PresetMessageEditor> createState() => _PresetMessageEditorState();
}

class _PresetMessageEditorState extends State<PresetMessageEditor> {
  late List<UIMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.from(widget.messages);
  }

  @override
  void didUpdateWidget(PresetMessageEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.messages != widget.messages) {
      _messages = List.from(widget.messages);
    }
  }

  void _notify() => widget.onChanged(_messages);

  void _addMessage(MessageRole role) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() {
      _messages = [
        ..._messages,
        UIMessage(
          id: id,
          role: role,
          parts: [UIMessagePart.text(content: '')],
          createdAt: DateTime.now(),
        ),
      ];
    });
    _notify();
  }

  void _updateMessage(int index, String text) {
    setState(() {
      _messages[index] = _messages[index].copyWith(
        parts: [UIMessagePart.text(content: text)],
      );
    });
    _notify();
  }

  void _removeMessage(int index) {
    setState(() => _messages = [..._messages]..removeAt(index));
    _notify();
  }

  void _moveUp(int index) {
    if (index <= 0) return;
    setState(() {
      final temp = _messages[index - 1];
      _messages[index - 1] = _messages[index];
      _messages[index] = temp;
    });
    _notify();
  }

  void _moveDown(int index) {
    if (index >= _messages.length - 1) return;
    setState(() {
      final temp = _messages[index + 1];
      _messages[index + 1] = _messages[index];
      _messages[index] = temp;
    });
    _notify();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(Icons.list_alt_outlined, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text(
              'Preset Messages',
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            Text(
              '${_messages.length} messages',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(width: 8),
            _buildAddButtons(theme),
          ],
        ),
        const SizedBox(height: 8),
        if (_messages.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.3)),
            ),
            child: Text(
              'No preset messages.\nThese messages are automatically sent at the start of a conversation.',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          )
        else
          ..._messages.asMap().entries.map((entry) {
            final index = entry.key;
            final msg = entry.value;
            return _PresetMessageTile(
              message: msg,
              index: index,
              total: _messages.length,
              onUpdate: (text) => _updateMessage(index, text),
              onRemove: () => _removeMessage(index),
              onMoveUp: () => _moveUp(index),
              onMoveDown: () => _moveDown(index),
            );
          }),
      ],
    );
  }

  Widget _buildAddButtons(ThemeData theme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () => _addMessage(MessageRole.system),
          icon: const Icon(Icons.add_circle_outline, size: 18),
          tooltip: 'Add System Message',
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: EdgeInsets.zero,
        ),
        IconButton(
          onPressed: () => _addMessage(MessageRole.user),
          icon: const Icon(Icons.person_add_outlined, size: 18),
          tooltip: 'Add User Message',
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: EdgeInsets.zero,
        ),
        IconButton(
          onPressed: () => _addMessage(MessageRole.assistant),
          icon: const Icon(Icons.smart_toy_outlined, size: 18),
          tooltip: 'Add Assistant Message',
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }
}

class _PresetMessageTile extends StatefulWidget {
  final UIMessage message;
  final int index;
  final int total;
  final ValueChanged<String> onUpdate;
  final VoidCallback onRemove;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;

  const _PresetMessageTile({
    required this.message,
    required this.index,
    required this.total,
    required this.onUpdate,
    required this.onRemove,
    required this.onMoveUp,
    required this.onMoveDown,
  });

  @override
  State<_PresetMessageTile> createState() => _PresetMessageTileState();
}

class _PresetMessageTileState extends State<_PresetMessageTile> {
  late TextEditingController _controller;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _extractText(widget.message));
  }

  @override
  void didUpdateWidget(_PresetMessageTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_extractText(oldWidget.message) != _extractText(widget.message) && !_isEditing) {
      _controller.text = _extractText(widget.message);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final roleColor = _getRoleColor(colorScheme);
    final roleLabel = _getRoleLabel();

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: roleColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Icon(_getRoleIcon(), size: 16, color: roleColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: roleColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        roleLabel,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: roleColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '#${widget.index + 1}',
                      style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                TextField(
                  controller: _controller,
                  minLines: 1,
                  maxLines: 4,
                  style: theme.textTheme.bodySmall,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    hintText: 'Enter message content...',
                  ),
                  onChanged: (value) {
                    _isEditing = true;
                    widget.onUpdate(value);
                  },
                  onSubmitted: (_) => _isEditing = false,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: widget.index > 0 ? widget.onMoveUp : null,
                icon: const Icon(Icons.keyboard_arrow_up, size: 16),
                tooltip: 'Move Up',
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                padding: EdgeInsets.zero,
              ),
              IconButton(
                onPressed: widget.index < widget.total - 1 ? widget.onMoveDown : null,
                icon: const Icon(Icons.keyboard_arrow_down, size: 16),
                tooltip: 'Move Down',
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                padding: EdgeInsets.zero,
              ),
              IconButton(
                onPressed: widget.onRemove,
                icon: const Icon(Icons.close, size: 14, color: Color(0xFFEF5350)),
                tooltip: 'Remove',
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getRoleColor(ColorScheme colorScheme) {
    switch (widget.message.role) {
      case MessageRole.user:
        return colorScheme.primary;
      case MessageRole.assistant:
        return colorScheme.tertiary;
      case MessageRole.system:
        return colorScheme.secondary;
      default:
        return colorScheme.outline;
    }
  }

  IconData _getRoleIcon() {
    switch (widget.message.role) {
      case MessageRole.user:
        return Icons.person;
      case MessageRole.assistant:
        return Icons.smart_toy;
      case MessageRole.system:
        return Icons.settings;
      default:
        return Icons.message;
    }
  }

  String _getRoleLabel() {
    switch (widget.message.role) {
      case MessageRole.user:
        return 'USER';
      case MessageRole.assistant:
        return 'ASSISTANT';
      case MessageRole.system:
        return 'SYSTEM';
      default:
        return 'UNKNOWN';
    }
  }
}

String _extractText(UIMessage msg) {
  return msg.parts
      .whereType<TextPart>()
      .map((e) => e.content)
      .join('\n');
}
