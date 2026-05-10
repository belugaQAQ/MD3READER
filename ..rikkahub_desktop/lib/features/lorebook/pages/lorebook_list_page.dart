import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/lorebook_model.dart';
import '../providers/lorebook_provider.dart';
import '../widgets/lorebook_entry_card.dart';

class LorebookListPage extends ConsumerStatefulWidget {
  const LorebookListPage({super.key});

  @override
  ConsumerState<LorebookListPage> createState() => _LorebookListPageState();
}

class _LorebookListPageState extends ConsumerState<LorebookListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(lorebookListProvider.notifier).loadLorebooks());
  }

  void _createLorebook() {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    context.push('/lorebooks/$id/edit');
  }

  void _editLorebook(String id) {
    context.push('/lorebooks/$id/edit');
  }

  Future<void> _deleteLorebook(Lorebook lorebook) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Lorebook'),
        content: Text('Are you sure you want to delete "${lorebook.name}"? This action cannot be undone.'),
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
      await ref.read(lorebookListProvider.notifier).deleteLorebook(lorebook.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${lorebook.name}" deleted'),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(lorebookListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 1,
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
        onPressed: _createLorebook,
        icon: const Icon(Icons.auto_stories),
        label: const Text('New Lorebook'),
        elevation: 4,
      ),
    );
  }

  Widget _buildAppBar(ColorScheme colorScheme, LorebookListState state) {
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
            'Lorebooks',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          SizedBox(
            width: 300,
            child: SearchBar(
              hintText: 'Search lorebooks...',
              leading: const Icon(Icons.search, size: 20),
              onChanged: (query) => ref.read(lorebookListProvider.notifier).search(query),
              padding: WidgetStateProperty.all<EdgeInsets>(const EdgeInsets.symmetric(horizontal: 16)),
              constraints: const BoxConstraints(maxHeight: 40),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${state.lorebooks.length} total | ${state.lorebooks.fold<int>(0, (sum, lb) => sum + lb.entries.length)} entries',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(LorebookListState state, ThemeData theme) {
    if (state.isLoading && state.lorebooks.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.lorebooks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text('Failed to load lorebooks', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(state.error!, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => ref.read(lorebookListProvider.notifier).loadLorebooks(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final filtered = ref.read(lorebookListProvider.notifier).filteredLorebooks;

    if (filtered.isEmpty) {
      return _buildEmptyState(state, theme);
    }

    return _buildLorebookGrid(filtered, theme);
  }

  Widget _buildEmptyState(LorebookListState state, ThemeData theme) {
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
          Icon(Icons.auto_stories_outlined, size: 64, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            'No lorebooks yet',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Create a world book to provide contextual knowledge for your assistants',
            style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _createLorebook,
            icon: const Icon(Icons.add),
            label: const Text('Create Lorebook'),
          ),
        ],
      ),
    );
  }

  Widget _buildLorebookGrid(List<Lorebook> lorebooks, ThemeData theme) {
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 420,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 2.2,
        ),
        itemCount: lorebooks.length,
        itemBuilder: (context, index) {
          final lorebook = lorebooks[index];
          bool _isHovered = false;

          return StatefulBuilder(
            builder: (context, setHovered) {
              return MouseRegion(
                onEnter: (_) => setHovered(() => _isHovered = true),
                onExit: (_) => setHovered(() => _isHovered = false),
                child: GestureDetector(
                  onTap: () => _editLorebook(lorebook.id),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    decoration: BoxDecoration(
                      color: _isHovered ? colorScheme.surfaceContainerHighest : colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _isHovered ? colorScheme.outlineVariant : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _editLorebook(lorebook.id),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [colorScheme.primaryContainer, colorScheme.tertiaryContainer],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.auto_stories, size: 24),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      lorebook.name,
                                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (lorebook.description != null && lorebook.description!.isNotEmpty)
                                      Text(
                                        lorebook.description!,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                              color: colorScheme.onSurfaceVariant,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.article_outlined, size: 14, color: colorScheme.onSurfaceVariant),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${lorebook.entries.length} entries',
                                          style: theme.textTheme.bodySmall?.copyWith(
                                                color: colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                        const SizedBox(width: 12),
                                        Icon(Icons.schedule, size: 14, color: colorScheme.onSurfaceVariant),
                                        const SizedBox(width: 4),
                                        Text(
                                          _formatDate(lorebook.updatedAt ?? DateTime.now()),
                                          style: theme.textTheme.bodySmall?.copyWith(
                                                color: colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                iconSize: 18,
                                icon: Icon(Icons.more_vert, size: 18, color: colorScheme.onSurfaceVariant),
                                onSelected: (value) {
                                  if (value == 'delete') _deleteLorebook(lorebook);
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                                        const SizedBox(width: 8),
                                        const Text('Delete'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 7) {
      return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    } else if (diff.inDays > 0) {
      return '${diff.inDays}d ago';
    } else if (diff.inHours > 0) {
      return '${diff.inHours}h ago';
    } else if (diff.inMinutes > 0) {
      return '${diff.inMinutes}m ago';
    }
    return 'Just now';
  }
}
