import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/assistant_model.dart';
import '../providers/assistant_provider.dart';
import '../widgets/assistant_card.dart';

class AssistantListPage extends ConsumerStatefulWidget {
  const AssistantListPage({super.key});

  @override
  ConsumerState<AssistantListPage> createState() => _AssistantListPageState();
}

class _AssistantListPageState extends ConsumerState<AssistantListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(assistantListProvider.notifier).loadAssistants());
  }

  void _createAssistant() {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    context.push('/assistants/$id/edit');
  }

  void _editAssistant(String id) {
    context.push('/assistants/$id/edit');
  }

  Future<void> _deleteAssistant(AssistantModel assistant) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Assistant'),
        content: Text('Are you sure you want to delete "${assistant.name}"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(assistantListProvider.notifier).deleteAssistant(assistant.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${assistant.name}" deleted'),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(assistantListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            extended: false,
            backgroundColor: colorScheme.surfaceContainerLow,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.smart_toy_outlined),
                selectedIcon: Icon(Icons.smart_toy),
                label: Text('Assistants'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.auto_stories_outlined),
                selectedIcon: Icon(Icons.auto_stories),
                label: Text('Lorebooks'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                _buildAppBar(colorScheme, state),
                Expanded(child: _buildContent(state, theme)),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createAssistant,
        icon: const Icon(Icons.add),
        label: const Text('New Assistant'),
        elevation: 4,
      ),
    );
  }

  Widget _buildAppBar(ColorScheme colorScheme, AssistantListState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Assistants',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          SizedBox(
            width: 300,
            child: SearchBar(
              hintText: 'Search assistants...',
              leading: const Icon(Icons.search, size: 20),
              onChanged: (query) => ref.read(assistantListProvider.notifier).search(query),
              padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 16)),
              constraints: const BoxConstraints(maxHeight: 40),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${state.assistants.length} total',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(AssistantListState state, ThemeData theme) {
    if (state.isLoading && state.assistants.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.assistants.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text('Failed to load assistants', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(state.error!, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => ref.read(assistantListProvider.notifier).loadAssistants(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final filtered = ref.read(assistantListProvider.notifier).filteredAssistants;

    if (filtered.isEmpty) {
      return _buildEmptyState(state, theme);
    }

    return _buildAssistantGrid(filtered);
  }

  Widget _buildEmptyState(AssistantListState state, ThemeData theme) {
    if (state.searchQuery.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(
              'No results found for "${state.searchQuery}"',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different search term',
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.smart_toy_outlined, size: 64, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            'No assistants yet',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first AI assistant to get started',
            style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _createAssistant,
            icon: const Icon(Icons.add),
            label: const Text('Create Assistant'),
          ),
        ],
      ),
    );
  }

  Widget _buildAssistantGrid(List<AssistantModel> assistants) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 400,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 2.4,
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
    );
  }
}
