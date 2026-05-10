import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/assistant.dart';
import '../../../data/repositories/assistant_repository.dart';

final assistantListProvider =
    AsyncNotifierProvider<AssistantListNotifier, List<Assistant>>(() {
  return AssistantListNotifier();
});

class AssistantListNotifier extends AsyncNotifier<List<Assistant>> {
  @override
  Future<List<Assistant>> build() async {
    final repo = ref.watch(assistantRepositoryProvider);
    return repo.getAllAssistants();
  }

  Future<void> addAssistant(Assistant assistant) async {
    state = const AsyncValue.loading();
    final repo = ref.read(assistantRepositoryProvider);
    await repo.insertAssistant(assistant);
    state = AsyncValue.data([...?state.valueOrNull, assistant]);
  }

  Future<void> updateAssistant(Assistant updated) async {
    final repo = ref.read(assistantRepositoryProvider);
    await repo.updateAssistant(updated);
    state = AsyncValue.data(
      state.valueOrNull?.map((a) => a.id == updated.id ? updated : a).toList() ?? [],
    );
  }

  Future<void> deleteAssistant(String id) async {
    final repo = ref.read(assistantRepositoryProvider);
    await repo.deleteAssistant(id);
    state = AsyncValue.data(
      state.valueOrNull?.where((a) => a.id != id).toList() ?? [],
    );
  }

  Future<void> copyAssistant(Assistant source) async {
    final copy = source.copyWith(
      id: const Uuid().v4(),
      name: '${source.name} (副本)',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await addAssistant(copy);
  }
}

class AssistantsPage extends ConsumerStatefulWidget {
  const AssistantsPage({super.key});

  @override
  ConsumerState<AssistantsPage> createState() => _AssistantsPageState();
}

class _AssistantsPageState extends ConsumerState<AssistantsPage> {
  String _searchQuery = '';
  Set<String> _selectedTagIds = {};

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final assistantsAsync = ref.watch(assistantListProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('助手'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.add),
                tooltip: '创建助手',
                onPressed: () => _showCreateDialog(context),
              ),
            ],
            floating: true,
            snap: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: '搜索助手...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.cancel),
                            onPressed: () => setState(() => _searchQuery = ''),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colorScheme.primary),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (_selectedTagIds.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: _selectedTagIds.map((tagId) {
                    return Chip(
                      label: Text(tagId),
                      onDeleted: () {
                        setState(() {
                          _selectedTagIds.remove(tagId);
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
          assistantsAsync.when(
            data: (assistants) {
              final filteredAssistants = assistants.where((assistant) {
                final matchesSearch = _searchQuery.isEmpty ||
                    assistant.name.toLowerCase().contains(_searchQuery.toLowerCase());
                final matchesTags = _selectedTagIds.isEmpty ||
                    assistant.tags.any((tagId) => _selectedTagIds.contains(tagId));
                return matchesSearch && matchesTags;
              }).toList();

              if (filteredAssistants.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.smart_toy_outlined,
                          size: 64,
                          color: colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isNotEmpty ? '未找到匹配的助手' : '暂无助手',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: colorScheme.outline,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _searchQuery.isNotEmpty
                              ? '尝试其他搜索关键词'
                              : '点击右上角按钮创建第一个助手',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colorScheme.outline.withValues(alpha: 0.7),
                              ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 500,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 2.5,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final assistant = filteredAssistants[index];
                      return _AssistantCard(
                        assistant: assistant,
                        onTap: () => context.push('/assistants/${assistant.id}'),
                        onShowActions: () => _showActionSheet(assistant),
                      );
                    },
                    childCount: filteredAssistants.length,
                  ),
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            error: (e, st) => SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text('加载失败: $e'),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('创建助手'),
      ),
    );
  }

  void _showActionSheet(Assistant assistant) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        assistant.name.isNotEmpty ? assistant.name[0].toUpperCase() : '?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      assistant.name.isNotEmpty ? assistant.name : '默认助手',
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.copy, color: Theme.of(context).colorScheme.primary),
              title: const Text('克隆'),
              onTap: () {
                Navigator.pop(context);
                ref.read(assistantListProvider.notifier).copyAssistant(assistant);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('"${assistant.name}" 已克隆')),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.delete_outline, color: Theme.of(context).colorScheme.error),
              title: Text('删除', style: TextStyle(color: Theme.of(context).colorScheme.error)),
              onTap: () async {
                Navigator.pop(context);
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('确认删除'),
                    content: Text('确定要删除 "${assistant.name}" 吗？此操作不可撤销。'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('取消'),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('删除'),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && mounted) {
                  await ref.read(assistantListProvider.notifier).deleteAssistant(assistant.id);
                }
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => _CreateAssistantDialog(
        onSave: (name) async {
          final assistant = Assistant(
            id: const Uuid().v4(),
            name: name,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          await ref.read(assistantListProvider.notifier).addAssistant(assistant);
          if (dialogContext.mounted) {
            Navigator.pop(dialogContext);
            context.push('/assistants/${assistant.id}');
          }
        },
      ),
    );
  }
}

class _AssistantCard extends StatelessWidget {
  final Assistant assistant;
  final VoidCallback onTap;
  final VoidCallback onShowActions;

  const _AssistantCard({
    required this.assistant,
    required this.onTap,
    required this.onShowActions,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    assistant.name.isNotEmpty ? assistant.name[0].toUpperCase() : '?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      assistant.name.isNotEmpty ? assistant.name : '默认助手',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (assistant.enableMemory)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '记忆已启用',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        if (assistant.tags.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          ...assistant.tags.take(2).map((tag) => Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: colorScheme.tertiaryContainer,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    tag,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: colorScheme.onTertiaryContainer,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              )),
                        ],
                        if (assistant.tags.length > 2)
                          Text(
                            '+${assistant.tags.length - 2}',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: colorScheme.outline,
                                ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: colorScheme.outline),
                onPressed: onShowActions,
                tooltip: '更多操作',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreateAssistantDialog extends StatefulWidget {
  final Future<void> Function(String name) onSave;

  const _CreateAssistantDialog({required this.onSave});

  @override
  State<_CreateAssistantDialog> createState() => _CreateAssistantDialogState();
}

class _CreateAssistantDialogState extends State<_CreateAssistantDialog> {
  final _nameController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('创建助手'),
      content: TextField(
        controller: _nameController,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: '名称',
          border: OutlineInputBorder(),
          hintText: '输入助手名称...',
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _isLoading ? null : _save,
          child: _isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('创建'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty) return;
    setState(() => _isLoading = true);
    try {
      await widget.onSave(_nameController.text.trim());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
