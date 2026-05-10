import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/assistant.dart';
import '../pages/assistants_page.dart';
import 'assistant_detail_page.dart';

class AssistantPromptPage extends ConsumerStatefulWidget {
  final String assistantId;

  const AssistantPromptPage({super.key, required this.assistantId});

  @override
  ConsumerState<AssistantPromptPage> createState() => _AssistantPromptPageState();
}

class _AssistantPromptPageState extends ConsumerState<AssistantPromptPage> {
  Assistant? _assistant;
  late TextEditingController _systemPromptController;
  late TextEditingController _messageTemplateController;

  final List<Map<String, String>> _availableVariables = [
    {'key': 'message', 'label': '消息内容'},
    {'key': 'role', 'label': '角色'},
    {'key': 'time', 'label': '时间'},
    {'key': 'date', 'label': '日期'},
    {'key': 'model_name', 'label': '模型名称'},
  ];

  @override
  void initState() {
    super.initState();
    _systemPromptController = TextEditingController();
    _messageTemplateController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAssistant();
    });
  }

  void _loadAssistant() {
    final assistant = ref.read(assistantDetailProvider(widget.assistantId));
    if (assistant != null && mounted) {
      setState(() {
        _assistant = assistant;
        _systemPromptController.text = assistant.systemPrompt;
        _messageTemplateController.text = assistant.messageTemplate;
      });
    }
  }

  @override
  void dispose() {
    _systemPromptController.dispose();
    _messageTemplateController.dispose();
    super.dispose();
  }

  void _update(Assistant updated) {
    setState(() => _assistant = updated);
    ref.read(assistantListProvider.notifier).updateAssistant(updated.copyWith(updatedAt: DateTime.now()));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final assistant = _assistant;

    if (assistant == null) {
      return Scaffold(
        backgroundColor: colorScheme.surface,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('提示词设置'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
            floating: true,
            snap: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Card(
                  color: colorScheme.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('系统提示词', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _systemPromptController,
                          maxLines: 6,
                          minLines: 4,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: '输入系统提示词...',
                          ),
                          onChanged: (value) => _update(assistant.copyWith(systemPrompt: value)),
                        ),
                        const SizedBox(height: 12),
                        Text('可用变量', style: Theme.of(context).textTheme.labelSmall),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: _availableVariables.map((varInfo) {
                            return GestureDetector(
                              onTap: () {
                                final cursorPos = _systemPromptController.selection.baseOffset;
                                final text = _systemPromptController.text;
                                final insertPos = cursorPos < 0 ? text.length : cursorPos;
                                final variable = '{{ ${varInfo['key']} }}';
                                final newText = text.substring(0, insertPos) +
                                    variable +
                                    text.substring(insertPos);
                                _systemPromptController.text = newText;
                                _systemPromptController.selection = TextSelection.collapsed(
                                  offset: insertPos + variable.length,
                                );
                                _update(assistant.copyWith(systemPrompt: newText));
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(varInfo['label']!,
                                      style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11)),
                                    const SizedBox(width: 4),
                                    Text('{{ ${varInfo['key']} }}',
                                      style: TextStyle(color: colorScheme.primary, fontSize: 10, fontFamily: 'monospace')),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: colorScheme.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('消息模板', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text('自定义用户消息的格式',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _messageTemplateController,
                          maxLines: 3,
                          minLines: 1,
                          style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: '{{ message }}',
                          ),
                          onChanged: (value) => _update(assistant.copyWith(messageTemplate: value)),
                        ),
                        const SizedBox(height: 12),
                        Text('可用变量', style: Theme.of(context).textTheme.labelSmall),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            {'key': 'role', 'label': '角色'},
                            {'key': 'message', 'label': '消息'},
                            {'key': 'time', 'label': '时间'},
                            {'key': 'date', 'label': '日期'},
                          ].map((varInfo) {
                            return GestureDetector(
                              onTap: () {
                                final cursorPos = _messageTemplateController.selection.baseOffset;
                                final text = _messageTemplateController.text;
                                final insertPos = cursorPos < 0 ? text.length : cursorPos;
                                final variable = '{{ ${varInfo['key']} }}';
                                final newText = text.substring(0, insertPos) +
                                    variable +
                                    text.substring(insertPos);
                                _messageTemplateController.text = newText;
                                _messageTemplateController.selection = TextSelection.collapsed(
                                  offset: insertPos + variable.length,
                                );
                                _update(assistant.copyWith(messageTemplate: newText));
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(varInfo['label']!,
                                      style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11)),
                                    const SizedBox(width: 4),
                                    Text('{{ ${varInfo['key']} }}',
                                      style: TextStyle(color: colorScheme.primary, fontSize: 10, fontFamily: 'monospace')),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('预览', style: Theme.of(context).textTheme.titleSmall),
                              const SizedBox(height: 8),
                              _buildPreviewItem(context, isUser: true, template: assistant.messageTemplate),
                              const SizedBox(height: 8),
                              _buildPreviewItem(context, isUser: false, template: assistant.messageTemplate),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: colorScheme.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('预设消息', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text('在对话开始时自动发送的消息',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                        ),
                        const SizedBox(height: 12),
                        ...assistant.presetMessages.asMap().entries.map((entry) {
                          final index = entry.key;
                          final preset = entry.value;
                          return _PresetMessageCard(
                            preset: preset,
                            index: index,
                            onUpdate: (updatedPreset) {
                              final newPresets = List<PresetMessage>.from(assistant.presetMessages);
                              newPresets[index] = updatedPreset;
                              _update(assistant.copyWith(presetMessages: newPresets));
                            },
                            onDelete: () {
                              final newPresets = List<PresetMessage>.from(assistant.presetMessages)..removeAt(index);
                              _update(assistant.copyWith(presetMessages: newPresets));
                            },
                          );
                        }),
                        OutlinedButton.icon(
                          onPressed: () {
                            final lastRole = assistant.presetMessages.isNotEmpty
                                ? assistant.presetMessages.last.role == 'user' ? 'assistant' : 'user'
                                : 'user';
                            final newPreset = PresetMessage(
                              id: const Uuid().v4(),
                              role: lastRole,
                              content: '',
                            );
                            _update(assistant.copyWith(presetMessages: [...assistant.presetMessages, newPreset]));
                          },
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('添加预设消息'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewItem(BuildContext context, {required bool isUser, required String template}) {
    final colorScheme = Theme.of(context).colorScheme;
    final role = isUser ? 'user' : 'assistant';
    final message = isUser ? '你好啊，有什么可以帮你的吗？' : '你好，我想了解一下...';

    final now = DateTime.now();

    String rendered = template
        .replaceAll('{{ message }}', message)
        .replaceAll('{{ role }}', role)
        .replaceAll('{{ time }}', '${now.hour}:${now.minute.toString().padLeft(2, '0')}')
        .replaceAll('{{ date }}', '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isUser ? colorScheme.primaryContainer : colorScheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Icon(
              isUser ? Icons.person : Icons.smart_toy,
              size: 14,
              color: isUser ? colorScheme.onPrimaryContainer : colorScheme.onTertiaryContainer,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isUser ? colorScheme.primaryContainer.withValues(alpha: 0.3) : colorScheme.tertiaryContainer.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              rendered,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}

class _PresetMessageCard extends StatefulWidget {
  final PresetMessage preset;
  final int index;
  final void Function(PresetMessage) onUpdate;
  final VoidCallback onDelete;

  const _PresetMessageCard({
    required this.preset,
    required this.index,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  State<_PresetMessageCard> createState() => _PresetMessageCardState();
}

class _PresetMessageCardState extends State<_PresetMessageCard> {
  late TextEditingController _controller;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.preset.content);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'user', label: Text('用户')),
                    ButtonSegment(value: 'assistant', label: Text('助手')),
                  ],
                  selected: {widget.preset.role},
                  onSelectionChanged: (types) {
                    widget.onUpdate(widget.preset.copyWith(role: types.first));
                  },
                  style: SegmentedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more, size: 20),
                  onPressed: () => setState(() => _expanded = !_expanded),
                  tooltip: _expanded ? '收起' : '展开',
                ),
                IconButton(
                  icon: Icon(Icons.close, size: 20, color: colorScheme.error),
                  onPressed: widget.onDelete,
                  tooltip: '删除',
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 8),
              TextField(
                controller: _controller,
                maxLines: 4,
                minLines: 2,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '输入消息内容...',
                ),
                onChanged: (value) => widget.onUpdate(widget.preset.copyWith(content: value)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
