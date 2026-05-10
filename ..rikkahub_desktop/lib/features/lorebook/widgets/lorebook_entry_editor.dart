import 'package:flutter/material.dart';
import '../models/lorebook_model.dart';
import 'injection_position_selector.dart';

class LorebookEntryEditor extends StatefulWidget {
  final LorebookEntry? initialEntry;
  final ValueChanged<LorebookEntry> onSave;

  const LorebookEntryEditor({super.key, this.initialEntry, required this.onSave});

  @override
  State<LorebookEntryEditor> createState() => _LorebookEntryEditorState();
}

class _LorebookEntryEditorState extends State<LorebookEntryEditor> {
  final _formKey = GlobalKey<FormState>();
  final _contentController = TextEditingController();
  final _commentController = TextEditingController();
  final _keywordsController = TextEditingController();
  final _regexPatternController = TextEditingController();
  final _priorityController = TextEditingController(text: '0');
  final _scanDepthController = TextEditingController(text: '100');
  final _depthController = TextEditingController();

  bool _useRegex = false;
  bool _caseSensitive = true;
  bool _alwaysActive = false;
  InjectionPosition _position = InjectionPosition.topOfChat;
  String? _regexError;

  @override
  void initState() {
    super.initState();
    final entry = widget.initialEntry;
    if (entry != null) {
      _contentController.text = entry.content;
      _commentController.text = entry.comment ?? '';
      _keywordsController.text = entry.keywords.join(', ');
      _regexPatternController.text = entry.regexPattern ?? '';
      _priorityController.text = entry.priority.toString();
      _scanDepthController.text = entry.scanDepth.toString();
      _depthController.text = entry.depth?.toString() ?? '';
      _useRegex = entry.useRegex;
      _caseSensitive = entry.caseSensitive;
      _alwaysActive = entry.alwaysActive;
      _position = entry.position;
    }
  }

  @override
  void dispose() {
    _contentController.dispose();
    _commentController.dispose();
    _keywordsController.dispose();
    _regexPatternController.dispose();
    _priorityController.dispose();
    _scanDepthController.dispose();
    _depthController.dispose();
    super.dispose();
  }

  void _validateRegex(String pattern) {
    if (pattern.isEmpty) {
      setState(() => _regexError = null);
      return;
    }
    try {
      RegExp(pattern);
      setState(() => _regexError = null);
    } catch (e) {
      setState(() => _regexError = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_contentController.text.trim().isEmpty) return;
    if (_useRegex && _regexError != null) return;

    final keywords = _keywordsController.text
        .split(',')
        .map((k) => k.trim())
        .where((k) => k.isNotEmpty)
        .toList();

    widget.onSave(LorebookEntry(
      id: widget.initialEntry?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      content: _contentController.text.trim(),
      keywords: keywords,
      regexPattern: _regexPatternController.text.trim().isEmpty ? null : _regexPatternController.text.trim(),
      useRegex: _useRegex,
      position: _position,
      depth: _depthController.text.trim().isEmpty ? null : int.tryParse(_depthController.text.trim()),
      priority: int.tryParse(_priorityController.text.trim()) ?? 0,
      scanDepth: int.tryParse(_scanDepthController.text.trim()) ?? 100,
      caseSensitive: _caseSensitive,
      alwaysActive: _alwaysActive,
      comment: _commentController.text.trim().isEmpty ? null : _commentController.text.trim(),
      createdAt: widget.initialEntry?.createdAt ?? DateTime.now(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.initialEntry != null ? 'Edit Entry' : 'New Entry',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _commentController,
              decoration: const InputDecoration(
                labelText: 'Comment / Name',
                hintText: 'Optional description for this entry',
                prefixIcon: Icon(Icons.label_outline),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _contentController,
              autofocus: widget.initialEntry == null,
              maxLines: 8,
              minLines: 4,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                labelText: 'Content *',
                hintText: 'The text that will be injected when triggered...',
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Icon(Icons.article_outlined),
                ),
                alignLabelWithHint: true,
              ),
              validator: (v) => (v != null && v.trim().isNotEmpty) ? null : 'Content is required',
            ),
            const SizedBox(height: 20),
            _buildTriggerSection(theme, colorScheme),
            const SizedBox(height: 20),
            _buildInjectionSection(theme, colorScheme),
            const SizedBox(height: 20),
            _buildControlSection(theme, colorScheme),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save, size: 18),
                  label: const Text('Save Entry'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTriggerSection(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Trigger Conditions', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        SwitchListTile(
          title: const Text('Always Active', style: TextStyle(fontSize: 14)),
          subtitle: const Text('This entry will always be injected regardless of triggers', style: TextStyle(fontSize: 12)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.3))),
          value: _alwaysActive,
          onChanged: (v) => setState(() => _alwaysActive = v),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        if (!_alwaysActive) ...[
          SwitchListTile(
            title: const Text('Use Regex Pattern', style: TextStyle(fontSize: 14)),
            subtitle: const Text('Match using regex instead of keywords', style: TextStyle(fontSize: 12)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.3))),
            value: _useRegex,
            onChanged: (v) => setState(() => _useRegex = v),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          const SizedBox(height: 8),
          if (_useRegex)
            TextFormField(
              controller: _regexPatternController,
              decoration: InputDecoration(
                labelText: 'Regex Pattern',
                hintText: r'e\.g\. \b(hello|hi)\b',
                prefixIcon: const Icon(Icons.code),
                errorText: _regexError,
                helperText: 'Enter a valid regex pattern',
              ),
              onChanged: _validateRegex,
            )
          else
            TextFormField(
              controller: _keywordsController,
              decoration: const InputDecoration(
                labelText: 'Keywords',
                hintText: 'comma separated: dragon, castle, magic',
                prefixIcon: Icon(Icons.tag),
                helperText: 'Separate multiple keywords with commas',
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildInjectionSection(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Injection Settings', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        InjectionPositionSelector(
          value: _position,
          onChanged: (p) => setState(() => _position = p),
        ),
        if (_position == InjectionPosition.atDepth) ...[
          const SizedBox(height: 10),
          TextFormField(
            controller: _depthController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Depth Position',
              hintText: 'Insert at specific message depth',
              prefixIcon: Icon(Icons.layers),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildControlSection(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Control Options', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _priorityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Priority',
                  helperText: 'Higher = processed first',
                  prefixIcon: Icon(Icons.sort),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _scanDepthController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Scan Depth',
                  helperText: 'How many messages to check',
                  prefixIcon: Icon(Icons.history),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Case Sensitive', style: TextStyle(fontSize: 14)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.3))),
          value: _caseSensitive,
          onChanged: (v) => setState(() => _caseSensitive = v),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
      ],
    );
  }
}
