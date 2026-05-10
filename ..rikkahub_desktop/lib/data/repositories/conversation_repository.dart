import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart' as db;
import '../datasources/local/database/app_database.dart' show appDatabaseProvider;
import '../models/conversation.dart';

abstract class ConversationRepository {
  Future<Conversation?> getConversationById(String id);

  Future<List<Conversation>> getAllConversations();

  Future<Conversation> insertConversation(Conversation conversation);

  Future<Conversation> updateConversation(Conversation conversation);

  Future<bool> deleteConversation(String id);

  Future<bool> existsConversationById(String id);
}

final conversationRepositoryProvider = Provider<ConversationRepository>((ref) {
  return ConversationRepositoryImpl(ref.watch(appDatabaseProvider));
});

class ConversationRepositoryImpl implements ConversationRepository {
  final db.AppDatabase _db;

  ConversationRepositoryImpl(this._db);

  @override
  Future<Conversation?> getConversationById(String id) async {
    final row = await (_db.select(_db.conversations)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToConversation(row);
  }

  @override
  Future<List<Conversation>> getAllConversations() async {
    final rows = await (_db.select(_db.conversations)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isPinned),
            (t) => OrderingTerm.desc(t.updatedAt),
          ]))
        .get();
    return rows.map(_rowToConversation).toList();
  }

  @override
  Future<Conversation> insertConversation(Conversation conversation) async {
    final now = DateTime.now();
    final companion = db.ConversationsCompanion(
      id: Value(conversation.id),
      title: Value(conversation.title),
      assistantId: Value(conversation.assistantId),
      isPinned: Value(conversation.isPinned),
      createdAt: Value(conversation.createdAt ?? now),
      updatedAt: Value(now),
    );
    await _db.into(_db.conversations).insert(companion);
    return conversation.copyWith(
      createdAt: conversation.createdAt ?? now,
      updatedAt: now,
    );
  }

  @override
  Future<Conversation> updateConversation(Conversation conversation) async {
    final now = DateTime.now();
    final companion = db.ConversationsCompanion(
      id: Value(conversation.id),
      title: Value(conversation.title),
      assistantId: Value(conversation.assistantId),
      isPinned: Value(conversation.isPinned),
      createdAt: Value(conversation.createdAt ?? now),
      updatedAt: Value(now),
    );
    await (_db.update(_db.conversations)..where((t) => t.id.equals(conversation.id)))
        .write(companion);
    return conversation.copyWith(updatedAt: now);
  }

  @override
  Future<bool> deleteConversation(String id) async {
    return (await (_db.delete(_db.conversations)..where((t) => t.id.equals(id))).go()) > 0;
  }

  @override
  Future<bool> existsConversationById(String id) async {
    final query = _db.selectOnly(_db.conversations)
      ..addColumns([_db.conversations.id.count()])
      ..where(_db.conversations.id.equals(id));
    final result = await query.getSingle();
    final count = result.read(_db.conversations.id.count());
    return (count as int) > 0;
  }

  Conversation _rowToConversation(db.Conversation row) {
    return Conversation(
      id: row.id,
      title: row.title,
      assistantId: row.assistantId,
      isPinned: row.isPinned,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
