import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/assistant_model.dart';
import '../providers/assistant_provider.dart';
import '../widgets/assistant_card.dart';

class AssistantPage extends ConsumerStatefulWidget {
  const AssistantPage({super.key});

  @override
  ConsumerState<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends ConsumerState<AssistantPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(assistantListProvider.notifier).loadAssistants());
  }

  void _createAssistant() {
    context.push('/assistant/new');
  }

  void _editAssistant(String id) {
    context.push('/assistant/$id');
  }

  Future<void> _deleteAssistant(AssistantModel assistant) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('删除助手'),
        content: Text('确定要删除 "${assistant.name}" 吗？此操作无法撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('删除'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(assistantListProvider.notifier).deleteAssistant(assistant.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(assistantListProvider);
    final assistants = ref.watch(assistantListProvider.notifier).filteredAssistants;

    if (state.isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('助手')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (state.error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('助手')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text('加载失败: ${state.error}'),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('助手'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _createAssistant,
            tooltip: '创建助手',
          ),
        ],
      ),
      body: assistants.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.smart_toy_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '暂无助手',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '点击右上角按钮创建第一个助手',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 300,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemCount: assistants.length,
              itemBuilder: (context, index) {
                final assistant = assistants[index];
                return AssistantCard(
                  assistant: assistant,
                  onTap: () => _editAssistant(assistant.id),
                  onEdit: () => _editAssistant(assistant.id),
                  onDelete: () => _deleteAssistant(assistant),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('创建助手'),
        onPressed: _createAssistant,
      ),
    );
  }
}
