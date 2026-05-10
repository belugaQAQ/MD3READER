import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/validators.dart';
import '../models/assistant_model.dart';
import '../providers/assistant_provider.dart';
import '../widgets/system_prompt_editor.dart';
import '../widgets/regex_rule_editor.dart';
import '../widgets/preset_message_editor.dart';
import '../../../services/ai/models/ai_models.dart';

class AssistantEditPage extends ConsumerStatefulWidget {
  final String assistantId;

  const AssistantEditPage({super.key, required this.assistantId});

  @override
  ConsumerState<AssistantEditPage> createState() => _AssistantEditPageState();
}

class _AssistantEditPageState extends ConsumerState<AssistantEditPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _avatarController = TextEditingController();
  final _modelController = TextEditingController();
  final _temperatureController = TextEditingController(text: '0.7');
  final _topPController = TextEditingController(text: '1.0');
  final _contextSizeController = TextEditingController(text: '20');
  final _thinkingBudgetController = TextEditingController();
  final _maxTokensController = TextEditingController();

  bool _streamOutput = true;
  bool _enableMemory = false;
  bool _useGlobalMemory = false;
  List<CustomHeader> _customHeaders = [];
  List<CustomBody> _customBodies = [];
  Set<String> _mcpServers = {};
  List<LocalToolOption> _localTools = [];
  List<String> _modeInjectionIds = [];
  List<String> _lorebookIds = [];
  Set<String> _enabledSkills = {};
  List<UIMessage> _presetMessages = [];
  List<AssistantRegex> _regexes = [];
  List<String> _quickReplies = [];
  String _systemPrompt = '';
  bool _isNew = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _isNew = widget.assistantId == 'new' || widget.assistantId.isEmpty;
    if (!_isNew) {
      _loadExistingAssistant();
    } else {
      _nameController.text = '';
    }
  }

  void _loadExistingAssistant() {
    final existing = ref.read(assistantListProvider.notifier).getAssistantById(widget.assistantId);
    if (existing != null) {
      _nameController.text = existing.name;
      _descriptionController.text = existing.description ?? '';
      _avatarController.text = existing.avatar ?? '';
      _modelController.text = existing.chatModelId ?? '';
      _temperatureController.text = existing.temperature.toString();
      _topPController.text = existing.topP.toString();
      _contextSizeController.text = existing.contextMessageSize.toString();
      _thinkingBudgetController.text = existing.thinkingBudget?.toString() ?? '';
      _maxTokensController.text = existing.maxTokens?.toString() ?? '';
      _streamOutput = existing.streamOutput;
      _enableMemory = existing.enableMemory;
      _useGlobalMemory = existing.useGlobalMemory;
      _customHeaders = List.from(existing.customHeaders);
      _customBodies = List.from(existing.customBodies);
      _mcpServers = Set.from(existing.mcpServers);
      _localTools = List.from(existing.localTools);
      _modeInjectionIds = List.from(existing.modeInjectionIds);
      _lorebookIds = List.from(existing.lorebookIds);
      _enabledSkills = Set.from(existing.enabledSkills);
      _presetMessages = List.from(existing.presetMessages);
      _regexes = List.from(existing.regexes);
      _quickReplies = List.from(existing.quickReplies);
      _systemPrompt = existing.systemPrompt;
    } else {
      setState(() => _isNew = true);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _avatarController.dispose();
    _modelController.dispose();
    _temperatureController.dispose();
    _topPController.dispose();
    _contextSizeController.dispose();
    _thinkingBudgetController.dispose();
    _maxTokensController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name is required'), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    final id = _isNew ? DateTime.now().millisecondsSinceEpoch.toString() : widget.assistantId;
    final assistant = AssistantModel(
      id: id,
      name: _nameController.text.trim(),
      avatar: _avatarController.text.trim().isEmpty ? null : _avatarController.text.trim(),
      description: _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
      chatModelId: _modelController.text.trim().isEmpty ? null : _modelController.text.trim(),
      systemPrompt: _systemPrompt,
      temperature: double.tryParse(_temperatureController.text) ?? 0.7,
      topP: double.tryParse(_topPController.text) ?? 1.0,
      contextMessageSize: int.tryParse(_contextSizeController.text) ?? 20,
      streamOutput: _streamOutput,
      enableMemory: _enableMemory,
      useGlobalMemory: _useGlobalMemory,
      thinkingBudget: int.tryParse(_thinkingBudgetController.text),
      maxTokens: int.tryParse(_maxTokensController.text),
      customHeaders: _customHeaders,
      customBodies: _customBodies,
      mcpServers: _mcpServers,
      localTools: _localTools,
      modeInjectionIds: _modeInjectionIds,
      lorebookIds: _lorebookIds,
      enabledSkills: _enabledSkills,
      presetMessages: _presetMessages,
      regexes: _regexes,
      quickReplies: _quickReplies,
      createdAt: _isNew ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );

    try {
      if (_isNew) {
        await ref.read(assistantListProvider.notifier).createAssistant(assistant);
      } else {
        await ref.read(assistantListProvider.notifier).updateAssistant(assistant);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isNew ? 'Assistant created' : 'Assistant updated'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Save failed: $e'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildAppBar(theme),
            _buildTabBar(theme),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBasicInfoTab(theme),
                  _buildModelConfigTab(theme),
                  _buildPromptTab(theme),
                  _buildAdvancedTab(theme),
                  _buildAssociationsTab(theme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          IconButton.outlined(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back, size: 20),
            tooltip: 'Back',
          ),
          const SizedBox(width: 8),
          Icon(_isNew ? Icons.add_circle_outline : Icons.edit_outlined, size: 22),
          const SizedBox(width: 8),
          Text(
            _isNew ? 'New Assistant' : 'Edit Assistant',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save, size: 18),
            label: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(ThemeData theme) {
    return Material(
      color: theme.colorScheme.surface,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelColor: theme.colorScheme.primary,
        unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
        indicatorColor: theme.colorScheme.primary,
        tabs: const [
          Tab(icon: Icon(Icons.info_outline), text: 'Basic'),
          Tab(icon: Icon(Icons.tune), text: 'Model'),
          Tab(icon: Icon(Icons.psychology), text: 'Prompt'),
          Tab(icon: Icon(Icons.settings_suggest), text: 'Advanced'),
          Tab(icon: Icon(Icons.link), text: 'Links'),
        ],
      ),
    );
  }

  Widget _buildBasicInfoTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Basic Information', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nameController,
            autofocus: _isNew,
            decoration: const InputDecoration(
              labelText: 'Name *',
              hintText: 'e.g., Code Expert, Creative Writer',
              prefixIcon: Icon(Icons.badge_outlined),
            ),
            validator: (v) => Validators.isNotEmpty(v) ? null : 'Name is required',
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'Brief description of this assistant...',
              prefixIcon: Icon(Icons.description_outlined),
            ),
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _avatarController,
            decoration: const InputDecoration(
              labelText: 'Avatar URL',
              hintText: 'https://example.com/avatar.png',
              prefixIcon: Icon(Icons.image_outlined),
              helperText: 'Leave empty for default avatar',
            ),
          ),
          const SizedBox(height: 24),
          Text('Quick Replies', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(
            'Suggested reply buttons shown during chat.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _QuickRepliesEditor(
            replies: _quickReplies,
            onChanged: (v) => setState(() => _quickReplies = v),
          ),
        ],
      ),
    );
  }

  Widget _buildModelConfigTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Model Configuration', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          DropdownMenu<String>(
            controller: _modelController,
            label: const Text('Chat Model'),
            dropdownMenuEntries: const [
              DropdownMenuEntry(value: '', label: 'Default Model'),
              DropdownMenuEntry(value: 'gpt-4o', label: 'GPT-4o'),
              DropdownMenuEntry(value: 'gpt-4o-mini', label: 'GPT-4o Mini'),
              DropdownMenuEntry(value: 'claude-sonnet-4-20250514', label: 'Claude Sonnet 4'),
              DropdownMenuEntry(value: 'claude-opus-4', label: 'Claude Opus 4'),
              DropdownMenuEntry(value: 'gemini-2.5-pro', label: 'Gemini 2.5 Pro'),
            ],
            leadingIcon: const Icon(Icons.model_training),
            width: 400,
          ),
          const SizedBox(height: 20),
          Text('Generation Parameters', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _temperatureController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Temperature',
                    helperText: '0.0 - 2.0',
                    suffixText: '\u00b0C',
                    prefixIcon: Icon(Icons.thermostat),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _topPController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Top P',
                    helperText: '0.0 - 1.0',
                    prefixIcon: Icon(Icons.pie_chart_outline),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _contextSizeController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Context Messages',
                    helperText: 'Number of recent messages',
                    prefixIcon: Icon(Icons.history),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _maxTokensController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Max Tokens',
                    helperText: 'Limit response length',
                    prefixIcon: Icon(Icons.data_usage),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _thinkingBudgetController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Thinking Budget',
                    helperText: 'Tokens for reasoning',
                    prefixIcon: Icon(Icons.psychology_alt),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: _buildSwitchOptions(theme)),
            ],
          ),
          const SizedBox(height: 20),
          Text('Output Options', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Stream Output'),
            subtitle: const Text('Display response as it generates'),
            value: _streamOutput,
            onChanged: (v) => setState(() => _streamOutput = v),
            contentPadding: EdgeInsets.zero,
          ),
          SwitchListTile(
            title: const Text('Enable Memory'),
            subtitle: const Text('Remember conversation context across sessions'),
            value: _enableMemory,
            onChanged: (v) => setState(() => _enableMemory = v),
            contentPadding: EdgeInsets.zero,
          ),
          if (_enableMemory)
            SwitchListTile(
              title: const Text('Use Global Memory'),
              subtitle: const Text('Share memory across all assistants'),
              value: _useGlobalMemory,
              onChanged: (v) => setState(() => _useGlobalMemory = v),
              contentPadding: EdgeInsets.zero,
            ),
        ],
      ),
    );
  }

  Widget _buildSwitchOptions(ThemeData theme) {
    return const SizedBox.shrink();
  }

  Widget _buildPromptTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SystemPromptEditor(
            initialValue: _systemPrompt,
            onChanged: (v) => setState(() => _systemPrompt = v),
          ),
          const SizedBox(height: 24),
          PresetMessageEditor(
            messages: _presetMessages,
            onChanged: (v) => setState(() => _presetMessages = v),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RegexRuleEditor(
            rules: _regexes,
            onChanged: (v) => setState(() => _regexes = v),
          ),
          const SizedBox(height: 24),
          _CustomHeadersEditor(
            headers: _customHeaders,
            onChanged: (v) => setState(() => _customHeaders = v),
          ),
          const SizedBox(height: 16),
          _CustomBodiesEditor(
            bodies: _customBodies,
            onChanged: (v) => setState(() => _customBodies = v),
          ),
        ],
      ),
    );
  }

  Widget _buildAssociationsTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Linked Lorebooks', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(
            'Select world books that provide context for this assistant.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _MultiSelectChips(
            items: const ['Fantasy World', 'Sci-Fi Universe', 'Modern City', 'Historical Era'],
            selectedItems: _lorebookIds,
            onChanged: (v) => setState(() => _lorebookIds = v),
            icon: Icons.auto_stories,
          ),
          const SizedBox(height: 24),
          Text('MCP Servers', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(
            'Connect MCP servers for tool capabilities.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _MultiSelectChips(
            items: const ['File System', 'Database', 'Web Search', 'Code Executor'],
            selectedItems: _mcpServers.toList(),
            onChanged: (v) => setState(() => _mcpServers = v.toSet()),
            icon: Icons.hub,
          ),
          const SizedBox(height: 24),
          Text('Enabled Skills', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              'code_completion', 'translation', 'summarization', 'creative_writing',
              'analysis', 'image_generation', 'web_search', 'file_management'
            ].map((skill) {
              final isSelected = _enabledSkills.contains(skill);
              return FilterChip(
                label: Text(
                  skill.replaceAll('_', ' ').capitalize(),
                  style: TextStyle(fontSize: 12),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _enabledSkills.add(skill);
                    } else {
                      _enabledSkills.remove(skill);
                    }
                  });
                },
                visualDensity: VisualDensity.compact,
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text('Mode Injections', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          _MultiSelectChips(
            items: const ['Roleplay Mode', 'Story Mode', 'Chat Mode', 'Instruction Mode'],
            selectedItems: _modeInjectionIds,
            onChanged: (v) => setState(() => _modeInjectionIds = v),
            icon: Icons.theater_comedy,
          ),
        ],
      ),
    );
  }
}

class _QuickRepliesEditor extends StatefulWidget {
  final List<String> replies;
  final ValueChanged<List<String>> onChanged;

  const _QuickRepliesEditor({required this.replies, required this.onChanged});

  @override
  State<_QuickRepliesEditor> createState() => _QuickRepliesEditorState();
}

class _QuickRepliesEditorState extends State<_QuickRepliesEditor> {
  late List<String> _replies;
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _replies = List.from(widget.replies);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addReply() {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _replies = [..._replies, _controller.text.trim()]);
    _controller.clear();
    widget.onChanged(_replies);
  }

  void _removeReply(int index) {
    setState(() => _replies = [..._replies]..removeAt(index));
    widget.onChanged(_replies);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        if (_replies.isNotEmpty)
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _replies.asMap().entries.map((entry) {
              return Chip(
                label: Text(entry.value, style: theme.textTheme.bodySmall),
                deleteIcon: Icon(Icons.close, size: 14),
                onDeleted: () => _removeReply(entry.key),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: const EdgeInsets.symmetric(horizontal: 4),
              );
            }).toList(),
          ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Type a quick reply...',
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                onSubmitted: (_) => _addReply(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              onPressed: _addReply,
              icon: const Icon(Icons.add, size: 18),
              tooltip: 'Add',
            ),
          ],
        ),
      ],
    );
  }
}

class _CustomHeadersEditor extends StatelessWidget {
  final List<CustomHeader> headers;
  final ValueChanged<List<CustomHeader>> onChanged;

  const _CustomHeadersEditor({required this.headers, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.http, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text('Custom Headers', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            Text('${headers.length} headers', style: theme.textTheme.bodySmall),
            IconButton(
              onPressed: () async {
                final result = await showDialog<Map<String, String>>(
                  context: context,
                  builder: (ctx) => _KeyValueDialog(title: 'Add Header'),
                );
                if (result != null && result['key']!.isNotEmpty) {
                  onChanged([...headers, CustomHeader(key: result['key']!, value: result['value'] ?? '')]);
                }
              },
              icon: const Icon(Icons.add, size: 18),
              tooltip: 'Add Header',
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...headers.asMap().entries.map((entry) {
          final index = entry.key;
          final header = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.colorScheme.outlineVariant.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(header.key, style: theme.textTheme.bodyMedium?.copyWith(fontFamily: 'monospace')),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: Text(
                      header.value,
                      style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace', color: theme.colorScheme.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () => onChanged([...headers]..removeAt(index)),
                    icon: const Icon(Icons.close, size: 16, color: Color(0xFFEF5350)),
                    constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _CustomBodiesEditor extends StatelessWidget {
  final List<CustomBody> bodies;
  final ValueChanged<List<CustomBody>> onChanged;

  const _CustomBodiesEditor({required this.bodies, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.data_object, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text('Custom Body Fields', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            Text('${bodies.length} fields', style: theme.textTheme.bodySmall),
            IconButton(
              onPressed: () async {
                final result = await showDialog<Map<String, String>>(
                  context: context,
                  builder: (ctx) => _KeyValueDialog(title: 'Add Body Field'),
                );
                if (result != null && result['key']!.isNotEmpty) {
                  onChanged([...bodies, CustomBody(key: result['key']!, value: result['value'] ?? '')]);
                }
              },
              icon: const Icon(Icons.add, size: 18),
              tooltip: 'Add Field',
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...bodies.asMap().entries.map((entry) {
          final index = entry.key;
          final body = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.colorScheme.outlineVariant.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(body.key, style: theme.textTheme.bodyMedium?.copyWith(fontFamily: 'monospace')),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: Text(
                      body.value,
                      style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace', color: theme.colorScheme.onSurfaceVariant),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () => onChanged([...bodies]..removeAt(index)),
                    icon: const Icon(Icons.close, size: 16, color: Color(0xFFEF5350)),
                    constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _KeyValueDialog extends StatefulWidget {
  final String title;
  const _KeyValueDialog({required this.title});

  @override
  State<_KeyValueDialog> createState() => _KeyValueDialogState();
}

class _KeyValueDialogState extends State<_KeyValueDialog> {
  final _keyController = TextEditingController();
  final _valueController = TextEditingController();

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _keyController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Key *'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _valueController,
              decoration: const InputDecoration(labelText: 'Value'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () => Navigator.pop(context, {'key': _keyController.text, 'value': _valueController.text}),
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class _MultiSelectChips extends StatelessWidget {
  final List<String> items;
  final List<String> selectedItems;
  final ValueChanged<List<String>> onChanged;
  final IconData icon;

  const _MultiSelectChips({
    required this.items,
    required this.selectedItems,
    required this.onChanged,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: items.map((item) {
        final isSelected = selectedItems.contains(item);
        return FilterChip(
          avatar: Icon(icon, size: 16),
          label: Text(item, style: TextStyle(fontSize: 13)),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              onChanged([...selectedItems, item]);
            } else {
              onChanged(selectedItems.where((i) => i != item).toList());
            }
          },
          visualDensity: VisualDensity.compact,
        );
      }).toList(),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
