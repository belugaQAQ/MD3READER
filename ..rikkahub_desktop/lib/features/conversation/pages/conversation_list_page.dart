import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/router/route_names.dart';
import '../../../data/models/conversation.dart';
import '../../../data/repositories/message_node_repository.dart' show messageNodeRepositoryProvider;
import '../providers/conversation_provider.dart';
import '../services/conversation_importer.dart';
import '../widgets/conversation_card.dart';
import '../widgets/conversation_menu.dart';
import '../widgets/conversation_search_bar.dart';
import '../widgets/export_dialog.dart';

class ConversationListPage extends ConsumerStatefulWidget {
  const ConversationListPage({super.key});

  @override
  ConsumerState<ConversationListPage> createState() => _ConversationListPageState();
}

class _ConversationListPageState extends ConsumerState<ConversationListPage> {
  String? _selectedConversationId;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(conversationListProvider.notifier).loadConversations());
  }

  Future<void> _handleMenuAction(
    Conversation conversation,
    ConversationMenuAction action,
    Offset position,
  ) async {
    switch (action) {
      case ConversationMenuAction.open:
        _openConversation(conversation.id);
        break;
      case ConversationMenuAction.editTitle:
        _showEditTitleDialog(conversation);
        break;
      case ConversationMenuAction.pin:
      case ConversationMenuAction.unpin:
        await ref.read(conversationListProvider.notifier).togglePin(conversation.id);
        break;
      case ConversationMenuAction.export:
        final nodes = await _loadMessageNodes(conversation.id);
        if (mounted && context.mounted) {
          await ExportDialog.show(context, conversation: conversation, messageNodes: nodes);
        }
        break;
      case ConversationMenuAction.delete:
        final confirmed = await ConversationMenu.confirmDelete(context, conversation.title);
        if (confirmed) {
          await ref.read(conversationListProvider.notifier).deleteConversation(conversation.id);
        }
        break;
    }
  }

  void _openConversation(String id) {
    setState(() => _selectedConversationId = id);
    context.push(AppRoutes.chatDetail.replaceAll(':id', id));
  }

  void _createNewChat() {
    context.push(AppRoutes.chatDetail.replaceAll(':id', 'new'));
  }

  Future<void> _showEditTitleDialog(Conversation conversation) async {
    final controller = TextEditingController(text: conversation.title);

    final newTitle = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Enter new title',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) => Navigator.of(context).pop(value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    controller.dispose();

    if (newTitle != null && newTitle.isNotEmpty) {
      await ref
          .read(conversationListProvider.notifier)
          .updateTitle(conversation.id, newTitle);
    }
  }

  Future<List<MessageNode>> _loadMessageNodes(String conversationId) async {
    try {
      return await ref
          .read(messageNodeRepositoryProvider)
          .getMessageNodesByConversationId(conversationId);
    } catch (_) {
      return [];
    }
  }

  Future<void> _importConversation() async {
    final result = await ref.read(conversationListProvider.notifier).importConversation(
      strategy: ImportConflictStrategy.rename,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.message ?? (result.success ? 'Imported successfully' : 'Import failed')),
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            result.success ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.error,
        duration: Duration(seconds: result.success ? 3 : 5),
        action: result.success
            ? null
            : SnackBarAction(
                label: 'Dismiss',
                textColor: Theme.of(context).colorScheme.onError,
                onPressed: () {},
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(conversationListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (index) {},
            extended: false,
            backgroundColor: colorScheme.surfaceContainerLow,
            destinations: [
              NavigationRailDestination(
                icon: const Icon(Icons.chat_bubble_outline),
                selectedIcon: const Icon(Icons.chat_bubble),
                label: const Text('Chats'),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: const Text('Settings'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                _buildAppBar(colorScheme),
                Expanded(child: _buildContent(state, theme)),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createNewChat,
        icon: const Icon(Icons.add),
        label: const Text('New Chat'),
        elevation: 4,
      ),
    );
  }

  Widget _buildAppBar(ColorScheme colorScheme) {
    final state = ref.watch(conversationListProvider);
    final notifier = ref.read(conversationListProvider.notifier);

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
            'Conversations',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          SizedBox(
            width: 320,
            child: ConversationSearchBar(
              query: state.searchQuery,
              onQueryChanged: notifier.search,
              currentSortOrder: state.sortOrder,
              onSortChanged: notifier.setSortOrder,
            ),
          ),
          const SizedBox(width: 12),
          IconButton.outlined(
            onPressed: _importConversation,
            icon: const Icon(Icons.file_upload_outlined, size: 20),
            tooltip: 'Import',
          ),
        ],
      ),
    );
  }

  Widget _buildContent(ConversationListState state, ThemeData theme) {
    if (state.isLoading && state.conversations.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.conversations.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text('Failed to load conversations', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(state.error!, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => ref.read(conversationListProvider.notifier).loadConversations(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final filtered = ref.read(conversationListProvider.notifier).filteredConversations;

    if (filtered.isEmpty) {
      return _buildEmptyState(state, theme);
    }

    return _buildConversationGrid(filtered, state);
  }

  Widget _buildEmptyState(ConversationListState state, ThemeData theme) {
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
          Icon(Icons.chat_bubble_outline, size: 64, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            'No conversations yet',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Start a new chat to begin',
            style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _createNewChat,
            icon: const Icon(Icons.add),
            label: const Text('New Chat'),
          ),
        ],
      ),
    );
  }

  Widget _buildConversationGrid(List<Conversation> conversations, ConversationListState state) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 380,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.6,
        ),
        itemCount: conversations.length,
        itemBuilder: (context, index) {
          final conv = conversations[index];
          return GestureDetector(
            onSecondaryTapDown: (details) async {
              final action = await ConversationMenu.show(
                context: context,
                position: details.globalPosition,
                isPinned: conv.isPinned,
                hasMessages: conv.messages.isNotEmpty,
              );
              if (action != null) {
                await _handleMenuAction(conv, action, details.globalPosition);
              }
            },
            child: ConversationCard(
              conversation: conv,
              isSelected: conv.id == _selectedConversationId,
              onTap: () => _openConversation(conv.id),
              onLongPress: () async {
                final renderBox = context.findRenderObject() as RenderBox;
                final size = renderBox.size;
                final action = await ConversationMenu.show(
                  context: context,
                  position: Offset(size.width / 2, size.height / 2),
                  isPinned: conv.isPinned,
                  hasMessages: conv.messages.isNotEmpty,
                );
                if (action != null) {
                  await _handleMenuAction(conv, action, Offset(size.width / 2, size.height / 2));
                }
              },
              onTitleChanged: (title) async {
                await ref.read(conversationListProvider.notifier).updateTitle(conv.id, title);
              },
            ),
          );
        },
      ),
    );
  }
}
