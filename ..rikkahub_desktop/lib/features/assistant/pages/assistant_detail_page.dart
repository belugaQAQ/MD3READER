import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/assistant.dart';
import '../pages/assistants_page.dart';

final assistantDetailProvider =
    Provider.family<Assistant?, String>((ref, id) {
  final assistantsAsync = ref.watch(assistantListProvider);
  return assistantsAsync.valueOrNull?.where((a) => a.id == id).firstOrNull;
});

class AssistantDetailPage extends ConsumerWidget {
  final String assistantId;

  const AssistantDetailPage({super.key, required this.assistantId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final assistant = ref.watch(assistantDetailProvider(assistantId));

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
            title: Text(assistant.name.isNotEmpty ? assistant.name : '默认助手'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
            floating: true,
            snap: true,
          ),
          SliverToBoxAdapter(
            child: _AssistantHeader(assistant: assistant),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildMenuCard(context, assistant),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, Assistant assistant) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(top: 8),
      color: colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.settings_outlined,
            title: '基本设置',
            description: '名称、模型、参数等',
            onTap: () => context.push('/assistants/${assistant.id}/basic'),
          ),
          const Divider(height: 1, indent: 56),
          _MenuItem(
            icon: Icons.message_outlined,
            title: '提示词设置',
            description: '系统提示词、消息模板等',
            onTap: () => context.push('/assistants/${assistant.id}/prompt'),
          ),
          const Divider(height: 1, indent: 56),
          _MenuItem(
            icon: Icons.psychology_outlined,
            title: '记忆管理',
            description: '配置助手记忆功能',
            onTap: () {},
          ),
          const Divider(height: 1, indent: 56),
          _MenuItem(
            icon: Icons.code_outlined,
            title: '请求设置',
            description: '自定义请求头和请求体',
            onTap: () {},
          ),
          const Divider(height: 1, indent: 56),
          _MenuItem(
            icon: Icons.extension_outlined,
            title: '扩展功能',
            description: '模式注入、世界书等',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _AssistantHeader extends StatelessWidget {
  final Assistant assistant;

  const _AssistantHeader({required this.assistant});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        const SizedBox(height: 24),
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: Text(
              assistant.name.isNotEmpty ? assistant.name[0].toUpperCase() : '?',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          assistant.name.isNotEmpty ? assistant.name : '默认助手',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (assistant.systemPrompt.isNotEmpty) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              assistant.systemPrompt.length > 100
                  ? '${assistant.systemPrompt.substring(0, 100)}...'
                  : assistant.systemPrompt,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.outline,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
        const SizedBox(height: 24),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.outline,
                        ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: colorScheme.outline),
          ],
        ),
      ),
    );
  }
}
