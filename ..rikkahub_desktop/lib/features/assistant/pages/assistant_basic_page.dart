import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/assistant.dart';
import '../pages/assistants_page.dart';
import 'assistant_detail_page.dart';

class AssistantBasicPage extends ConsumerStatefulWidget {
  final String assistantId;

  const AssistantBasicPage({super.key, required this.assistantId});

  @override
  ConsumerState<AssistantBasicPage> createState() => _AssistantBasicPageState();
}

class _AssistantBasicPageState extends ConsumerState<AssistantBasicPage> {
  Assistant? _assistant;
  late TextEditingController _nameController;
  late TextEditingController _maxTokensController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _maxTokensController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAssistant();
    });
  }

  void _loadAssistant() {
    final assistant = ref.read(assistantDetailProvider(widget.assistantId));
    if (assistant != null && mounted) {
      setState(() {
        _assistant = assistant;
        _nameController.text = assistant.name;
        _maxTokensController.text = assistant.maxTokens?.toString() ?? '';
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _maxTokensController.dispose();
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
            title: const Text('基本设置'),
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
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Center(
                          child: Text(
                            assistant.name.isNotEmpty ? assistant.name[0].toUpperCase() : '?',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  color: colorScheme.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('基本信息', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: '名称',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) => _update(assistant.copyWith(name: value)),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('使用助手头像'),
                            Switch(
                              value: assistant.useAssistantAvatar,
                              onChanged: (value) => _update(assistant.copyWith(useAssistantAvatar: value)),
                            ),
                          ],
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
                        Text('模型设置', style: Theme.of(context).textTheme.titleSmall),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: '聊天模型',
                            border: OutlineInputBorder(),
                            helperText: '留空则使用全局默认模型',
                          ),
                          value: assistant.modelId?.isNotEmpty == true ? assistant.modelId : null,
                          items: const [
                            DropdownMenuItem(value: 'gpt-4o-mini', child: Text('GPT-4o Mini')),
                            DropdownMenuItem(value: 'gpt-4o', child: Text('GPT-4o')),
                            DropdownMenuItem(value: 'gpt-3.5-turbo', child: Text('GPT-3.5 Turbo')),
                            DropdownMenuItem(value: 'claude-3-haiku', child: Text('Claude 3 Haiku')),
                            DropdownMenuItem(value: 'claude-3-sonnet', child: Text('Claude 3 Sonnet')),
                          ],
                          onChanged: (value) => _update(assistant.copyWith(modelId: value)),
                        ),
                        const SizedBox(height: 16),
                        _buildTemperatureSetting(context, assistant),
                        const Divider(),
                        _buildTopPSetting(context, assistant),
                        const Divider(),
                        _buildContextSizeSetting(context, assistant),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('流式输出'),
                                Text('逐字显示AI回复，提升响应体验',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                                ),
                              ],
                            )),
                            Switch(
                              value: assistant.streamOutput,
                              onChanged: (value) => _update(assistant.copyWith(streamOutput: value)),
                            ),
                          ],
                        ),
                        const Divider(),
                        _buildMaxTokensSetting(context, assistant),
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

  Widget _buildTemperatureSetting(BuildContext context, Assistant assistant) {
    final colorScheme = Theme.of(context).colorScheme;
    final temp = assistant.temperature ?? 0.7;

    String getLabel(double t) {
      if (t <= 0.3) return '严格';
      if (t <= 1.0) return '平衡';
      if (t <= 1.5) return '创意';
      return '混沌';
    }

    Color getLabelColor(double t) {
      if (t <= 0.3) return Colors.blue;
      if (t <= 1.0) return Colors.green;
      if (t <= 1.5) return Colors.orange;
      return Colors.red;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('温度'),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(
                  value: assistant.temperature != null,
                  onChanged: (enabled) => _update(
                    assistant.copyWith(temperature: enabled ? 1.0 : null),
                  ),
                ),
              ],
            ),
          ],
        ),
        if (assistant.temperature != null) ...[
          Slider(
            value: temp,
            min: 0,
            max: 2,
            divisions: 20,
            label: temp.toStringAsFixed(2),
            onChanged: (value) => _update(assistant.copyWith(temperature: double.parse(value.toStringAsFixed(2)))),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(temp.toStringAsFixed(2), style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11)),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: getLabelColor(temp).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(getLabel(temp), style: TextStyle(color: getLabelColor(temp), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTopPSetting(BuildContext context, Assistant assistant) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Top P'),
                Text('控制采样范围，值越小输出越确定',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                ),
              ],
            )),
            Switch(
              value: assistant.topP != null,
              onChanged: (enabled) => _update(assistant.copyWith(topP: enabled ? 1.0 : null)),
            ),
          ],
        ),
        if (assistant.topP != null) ...[
          Slider(
            value: assistant.topP!,
            min: 0,
            max: 1,
            divisions: 10,
            label: assistant.topP!.toStringAsFixed(1),
            onChanged: (value) => _update(assistant.copyWith(topP: double.parse(value.toStringAsFixed(1)))),
          ),
          Text('当前值: ${assistant.topP!.toStringAsFixed(1)}',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colorScheme.secondary.withValues(alpha: 0.75)),
          ),
        ],
      ],
    );
  }

  Widget _buildContextSizeSetting(BuildContext context, Assistant assistant) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('上下文消息数量',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text('限制发送给模型的最近消息数量（0为不限制）',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: 8),
        Slider(
          value: assistant.contextMessageSize.toDouble(),
          min: 0,
          max: 512,
          divisions: 512,
          label: assistant.contextMessageSize > 0 ? '${assistant.contextMessageSize} 条' : '不限制',
          onChanged: (value) => _update(assistant.copyWith(contextMessageSize: value.round())),
        ),
        Text(
          assistant.contextMessageSize > 0
              ? '保留最近 ${assistant.contextMessageSize} 条消息'
              : '不限制消息数量',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colorScheme.secondary.withValues(alpha: 0.75)),
        ),
      ],
    );
  }

  Widget _buildMaxTokensSetting(BuildContext context, Assistant assistant) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('最大Token数',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text('限制单次回复的最大长度（留空为不限制）',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _maxTokensController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: '例如: 4096',
          ),
          onChanged: (value) {
            final tokens = int.tryParse(value);
            _update(assistant.copyWith(maxTokens: tokens != null && tokens > 0 ? tokens : null));
          },
        ),
        if (assistant.maxTokens != null)
          Text('限制为 ${assistant.maxTokens} 个Token',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colorScheme.secondary.withValues(alpha: 0.75)),
          ),
      ],
    );
  }
}
