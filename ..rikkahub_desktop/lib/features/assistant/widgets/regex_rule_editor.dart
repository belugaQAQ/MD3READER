import 'package:flutter/material.dart';
import '../models/assistant_model.dart';

class RegexRuleEditor extends StatefulWidget {
  final List<AssistantRegex> rules;
  final ValueChanged<List<AssistantRegex>> onChanged;

  const RegexRuleEditor({
    super.key,
    required this.rules,
    required this.onChanged,
  });

  @override
  State<RegexRuleEditor> createState() => _RegexRuleEditorState();
}

class _RegexRuleEditorState extends State<RegexRuleEditor> {
  late List<AssistantRegex> _rules;

  @override
  void initState() {
    super.initState();
    _rules = List.from(widget.rules);
  }

  @override
  void didUpdateWidget(RegexRuleEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rules != widget.rules) {
      _rules = List.from(widget.rules);
    }
  }

  void _notify() => widget.onChanged(_rules);

  void _addRule() {
    showDialog(
      context: context,
      builder: (context) => _RegexRuleDialog(
        onSave: (rule) {
          setState(() => _rules = [..._rules, rule]);
          _notify();
        },
      ),
    );
  }

  void _editRule(int index) {
    showDialog(
      context: context,
      builder: (context) => _RegexRuleDialog(
        initialRule: _rules[index],
        onSave: (rule) {
          setState(() {
            _rules[index] = rule;
          });
          _notify();
        },
      ),
    );
  }

  void _removeRule(int index) {
    setState(() => _rules = [..._rules]..removeAt(index));
    _notify();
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
            Icon(Icons.code, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text(
              'Regex Rules',
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            Text(
              '${_rules.length} rules',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: _addRule,
              icon: const Icon(Icons.add, size: 18),
              tooltip: 'Add Rule',
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (_rules.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.colorScheme.outlineVariant.withOpacity(0.3),
              ),
            ),
            child: Text(
              'No regex rules configured.\nAdd rules to transform AI output.',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          )
        else
          ..._rules.asMap().entries.map((entry) {
            final index = entry.key;
            final rule = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _RegexRuleTile(
                rule: rule,
                index: index,
                onEdit: () => _editRule(index),
                onDelete: () => _removeRule(index),
              ),
            );
          }),
      ],
    );
  }
}

class _RegexRuleTile extends StatelessWidget {
  final AssistantRegex rule;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _RegexRuleTile({
    required this.rule,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Text(
              '${index + 1}',
              style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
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
                Text(
                  rule.pattern,
                  style: theme.textTheme.bodyMedium?.copyWith(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w500,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '\u2192 ${rule.replacement}',
                  style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        color: colorScheme.onSurfaceVariant,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _buildFlagChip(rule.isGlobal, 'G', colorScheme),
          const SizedBox(width: 4),
          _buildFlagChip(rule.caseSensitive, 'CS', colorScheme),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onEdit,
            icon: Icon(Icons.edit_outlined, size: 16),
            tooltip: 'Edit',
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            padding: EdgeInsets.zero,
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(Icons.delete_outline, size: 16, color: Colors.red[400]),
            tooltip: 'Delete',
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildFlagChip(bool active, String label, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: active ? colorScheme.primaryContainer : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9,
          color: active ? colorScheme.primary : colorScheme.onSurfaceVariant,
          fontWeight: active ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _RegexRuleDialog extends StatefulWidget {
  final AssistantRegex? initialRule;
  final ValueChanged<AssistantRegex> onSave;

  const _RegexRuleDialog({this.initialRule, required this.onSave});

  @override
  State<_RegexRuleDialog> createState() => _RegexRuleDialogState();
}

class _RegexRuleDialogState extends State<_RegexRuleDialog> {
  late TextEditingController _patternController;
  late TextEditingController _replacementController;
  late TextEditingController _priorityController;
  bool _isGlobal = false;
  bool _caseSensitive = false;
  String? _patternError;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialRule;
    _patternController = TextEditingController(text: initial?.pattern ?? '');
    _replacementController = TextEditingController(text: initial?.replacement ?? '');
    _priorityController = TextEditingController(text: initial?.priority?.toString() ?? '0');
    _isGlobal = initial?.isGlobal ?? false;
    _caseSensitive = initial?.caseSensitive ?? false;
  }

  @override
  void dispose() {
    _patternController.dispose();
    _replacementController.dispose();
    _priorityController.dispose();
    super.dispose();
  }

  void _validatePattern(String pattern) {
    try {
      RegExp(pattern);
      setState(() => _patternError = null);
    } catch (e) {
      setState(() => _patternError = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _save() {
    if (_patternController.text.trim().isEmpty || _patternError != null) return;
    widget.onSave(AssistantRegex(
      id: widget.initialRule?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      pattern: _patternController.text.trim(),
      replacement: _replacementController.text.trim(),
      isGlobal: _isGlobal,
      caseSensitive: _caseSensitive,
      priority: int.tryParse(_priorityController.text.trim()) ?? 0,
    ));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(widget.initialRule != null ? 'Edit Regex Rule' : 'Add Regex Rule'),
      content: SizedBox(
        width: 450,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _patternController,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Pattern *',
                hintText: r'e\.g\. \*\*text\*\*',
                prefixIcon: const Icon(Icons.code),
                errorText: _patternError,
                helperText: 'Supports regex syntax',
              ),
              onChanged: _validatePattern,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _replacementController,
              decoration: const InputDecoration(
                labelText: 'Replacement',
                hintText: 'Replacement text',
                prefixIcon: Icon(Icons.swap_horiz),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priorityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Priority',
                hintText: '0',
                prefixIcon: Icon(Icons.sort),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SwitchListTile(
                    title: const Text('Global', style: TextStyle(fontSize: 13)),
                    subtitle: const Text('Replace all matches', style: TextStyle(fontSize: 11)),
                    value: _isGlobal,
                    onChanged: (v) => setState(() => _isGlobal = v),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: SwitchListTile(
                    title: const Text('Case Sensitive', style: TextStyle(fontSize: 13)),
                    value: _caseSensitive,
                    onChanged: (v) => setState(() => _caseSensitive = v),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
