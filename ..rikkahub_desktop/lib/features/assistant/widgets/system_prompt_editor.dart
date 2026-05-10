import 'package:flutter/material.dart';

class SystemPromptEditor extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;
  final int? minLines;
  final int? maxLines;

  const SystemPromptEditor({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.minLines = 6,
    this.maxLines = 20,
  });

  @override
  State<SystemPromptEditor> createState() => _SystemPromptEditorState();
}

class _SystemPromptEditorState extends State<SystemPromptEditor> {
  late TextEditingController _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(SystemPromptEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller.text = widget.initialValue;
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(Icons.psychology_outlined, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text(
              'System Prompt',
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            Text(
              '${_controller.text.length} chars',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () => setState(() => _isExpanded = !_isExpanded),
              icon: Icon(
                _isExpanded ? Icons.compress : Icons.expand,
                size: 18,
              ),
              tooltip: _isExpanded ? 'Collapse' : 'Expand',
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.colorScheme.outlineVariant.withOpacity(0.3)),
          ),
          child: TextField(
            controller: _controller,
            minLines: _isExpanded ? widget.maxLines : widget.minLines,
            maxLines: _isExpanded ? null : widget.maxLines,
            expands: false,
            textAlignVertical: TextAlignVertical.top,
            style: theme.textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                  fontSize: 13,
                ),
            decoration: InputDecoration(
              hintText: 'Enter system prompt for the assistant...',
              hintStyle: TextStyle(
                color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                fontFamily: 'monospace',
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(12),
              isDense: true,
            ),
            onChanged: widget.onChanged,
          ),
        ),
        const SizedBox(height: 4),
        _buildPromptTemplates(theme),
      ],
    );
  }

  Widget _buildPromptTemplates(ThemeData theme) {
    final templates = [
      ('You are a helpful assistant.', 'General'),
      ('You are a code expert. Provide clean, well-commented code.', 'Coder'),
      ('You are a creative writer. Write vividly and engagingly.', 'Writer'),
      ('Translate text accurately while preserving tone and context.', 'Translator'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: templates.map((template) {
          return Padding(
            padding: const EdgeInsets.only(right: 6),
            child: ActionChip(
              label: Text(template.$2, style: theme.textTheme.labelSmall),
              onPressed: () {
                _controller.text = template.$1;
                widget.onChanged(template.$1);
              },
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          );
        }).toList(),
      ),
    );
  }
}
