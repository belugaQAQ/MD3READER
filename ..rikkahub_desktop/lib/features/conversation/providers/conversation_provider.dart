import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/conversation.dart';
import '../../../data/repositories/conversation_repository.dart';
import '../../../data/repositories/message_node_repository.dart';

import '../services/conversation_importer.dart';

enum ConversationSortOrder { updatedAt, createdAt, title }

class ConversationListState {
  final List<Conversation> conversations;
  final bool isLoading;
  final String? error;
  final String searchQuery;
  final ConversationSortOrder sortOrder;

  const ConversationListState({
    this.conversations = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
    this.sortOrder = ConversationSortOrder.updatedAt,
  });

  ConversationListState copyWith({
    List<Conversation>? conversations,
    bool? isLoading,
    String? error,
    String? searchQuery,
    ConversationSortOrder? sortOrder,
    bool clearError = false,
  }) {
    return ConversationListState(
      conversations: conversations ?? this.conversations,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      searchQuery: searchQuery ?? this.searchQuery,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

final conversationListProvider =
    StateNotifierProvider<ConversationListNotifier, ConversationListState>((ref) {
  return ConversationListNotifier(
    ref.watch(conversationRepositoryProvider),
    ref.watch(messageNodeRepositoryProvider),
  );
});

class ConversationListNotifier extends StateNotifier<ConversationListState> {
  final ConversationRepository _conversationRepo;
  final MessageNodeRepository _messageNodeRepo;

  ConversationListNotifier(this._conversationRepo, this._messageNodeRepo)
      : super(const ConversationListState());

  Future<void> loadConversations() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final conversations = await _conversationRepo.getAllConversations();
      state = state.copyWith(conversations: conversations, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<Conversation> createConversation(String assistantId) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final conv = await _conversationRepo.createConversation(
      id: id,
      assistantId: assistantId,
    );
    state = state.copyWith(conversations: [conv, ...state.conversations]);
    return conv;
  }

  Future<void> deleteConversation(String id) async {
    await _messageNodeRepo.deleteMessageNodesByConversationId(id);
    await _conversationRepo.deleteConversation(id);
    state = state.copyWith(
      conversations: state.conversations.where((c) => c.id != id).toList(),
    );
  }

  Future<void> togglePin(String id) async {
    await _conversationRepo.togglePin(id);
    await loadConversations();
  }

  Future<void> updateTitle(String id, String title) async {
    if (title.trim().isEmpty) return;
    await _conversationRepo.updateTitle(id, title.trim());
    await loadConversations();
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSortOrder(ConversationSortOrder order) {
    state = state.copyWith(sortOrder: order);
  }

  List<Conversation> get filteredConversations {
    var list = state.conversations;

    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list
          .where((c) => c.title.toLowerCase().contains(query))
          .toList();
    }

    switch (state.sortOrder) {
      case ConversationSortOrder.updatedAt:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return (b.updatedAt ?? DateTime.now()).compareTo(a.updatedAt ?? DateTime.now());
        });
        break;
      case ConversationSortOrder.createdAt:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now());
        });
        break;
      case ConversationSortOrder.title:
        list.sort((a, b) {
          if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
        break;
    }

    return list;
  }

  List<String> get conversationIds =>
      state.conversations.map((c) => c.id).toList();

  Future<ImportResult> importConversation({
    required ImportConflictStrategy strategy,
    String? customSuffix,
  }) async {
    final result = await ConversationImporter.pickAndImport(
      existingIds: conversationIds,
      defaultStrategy: strategy,
      customSuffix: customSuffix,
    );

    if (result.success && result.conversationId != null) {
      final data = result.importedData!;
      await _conversationRepo.createConversation(
        id: data.conversation.id,
        assistantId: data.conversation.assistantId,
      );
      await _conversationRepo.updateTitle(
        data.conversation.id,
        data.conversation.title,
      );

      for (var i = 0; i < data.messageNodes.length; i++) {
        final node = data.messageNodes[i];
        await _messageNodeRepo.createMessageNode(
          id: node.id,
          conversationId: data.conversation.id,
          index: i,
          messages: node.messages,
          selectIndex: node.selectIndex,
        );
      }

      await loadConversations();
    }

    return result;
  }
}
