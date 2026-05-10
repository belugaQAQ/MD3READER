import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/conversation.dart' as model;
import '../../services/ai/models/ai_models.dart';
import '../datasources/local/database/app_database.dart' as db;
import '../datasources/local/database/app_database.dart' show appDatabaseProvider;

final messageNodeRepositoryProvider = Provider<MessageNodeRepository>((ref) {
  return MessageNodeRepository(ref.watch(appDatabaseProvider));
});

class MessageNodeRepository {
  final db.AppDatabase _db;

  MessageNodeRepository(this._db);

  Future<List<model.MessageNode>> getMessageNodesByConversationId(
      String conversationId) async {
    final rows = await (_db.select(_db.messageNodes)
          ..where((t) => t.conversationId.equals(conversationId))
          ..orderBy([(t) => OrderingTerm.asc(t.index)]))
        .get();
    return rows.map(_rowToMessageNode).toList();
  }

  Future<model.MessageNode?> getMessageNodeById(String id) async {
    final row = await (_db.select(_db.messageNodes)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToMessageNode(row);
  }

  Future<model.MessageNode> insertMessageNode(model.MessageNode node,
      {required String conversationId, required int index}) async {
    final messagesJson =
        jsonEncode(node.messages.map((m) => m.toJson()).toList());
    final companion = db.MessageNodesCompanion(
      id: Value(node.id),
      conversationId: Value(conversationId),
      index: Value(index),
      messagesJson: Value(messagesJson),
      selectIndex: Value(node.selectIndex),
      isFavorite: const Value(false),
    );
    await _db.into(_db.messageNodes).insert(companion);
    return node;
  }

  Future<model.MessageNode> createMessageNode({
    required String id,
    required String conversationId,
    required int index,
    required List<UIMessage> messages,
    int selectIndex = 0,
  }) async {
    final messagesJson = jsonEncode(messages.map((m) => m.toJson()).toList());
    final companion = db.MessageNodesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      index: Value(index),
      messagesJson: Value(messagesJson),
      selectIndex: Value(selectIndex),
      isFavorite: const Value(false),
    );
    await _db.into(_db.messageNodes).insert(companion);
    return model.MessageNode(
      id: id,
      messages: messages,
      selectIndex: selectIndex,
    );
  }

  Future<bool> updateMessageNode(
      model.MessageNode node, String conversationId, int index) async {
    final messagesJson =
        jsonEncode(node.messages.map((m) => m.toJson()).toList());
    return (await (_db.update(_db.messageNodes)
          ..where((t) => t.id.equals(node.id)))
        .write(db.MessageNodesCompanion(
          conversationId: Value(conversationId),
          index: Value(index),
          messagesJson: Value(messagesJson),
          selectIndex: Value(node.selectIndex),
        ))) >
        0;
  }

  Future<bool> updateMessages(String id, List<UIMessage> messages) async {
    final messagesJson = jsonEncode(messages.map((m) => m.toJson()).toList());
    return (await (_db.update(_db.messageNodes)..where((t) => t.id.equals(id)))
            .write(db.MessageNodesCompanion(messagesJson: Value(messagesJson)))) >
        0;
  }

  Future<bool> updateSelectIndex(String id, int selectIndex) async {
    return (await (_db.update(_db.messageNodes)..where((t) => t.id.equals(id)))
            .write(db.MessageNodesCompanion(selectIndex: Value(selectIndex)))) >
        0;
  }

  Future<bool> toggleFavorite(String id) async {
    final node = await getMessageNodeById(id);
    if (node == null) return false;
    return (await (_db.update(_db.messageNodes)..where((t) => t.id.equals(id)))
            .write(db.MessageNodesCompanion(isFavorite: Value(node.selectIndex != 1)))) >
        0;
  }

  Future<bool> deleteMessageNode(String id) async {
    return (await (_db.delete(_db.messageNodes)..where((t) => t.id.equals(id))).go()) >
        0;
  }

  Future<int> deleteMessageNodesByConversationId(String conversationId) async {
    return (await (_db.delete(_db.messageNodes)
          ..where((t) => t.conversationId.equals(conversationId)))
        .go());
  }

  Future<int> getMaxIndexByConversationId(String conversationId) async {
    final result = await (_db.selectOnly(_db.messageNodes)
          ..addColumns([_db.messageNodes.index])
          ..where(_db.messageNodes.conversationId.equals(conversationId)))
        .getSingleOrNull();
    if (result == null) return -1;
    final maxIndex = result.read(_db.messageNodes.index);
    return maxIndex ?? -1;
  }

  model.MessageNode _rowToMessageNode(db.MessageNode row) {
    final List<dynamic> messagesJson = jsonDecode(row.messagesJson);
    final messages = messagesJson
        .map((json) => UIMessage.fromJson(json as Map<String, dynamic>))
        .toList();
    return model.MessageNode(
      id: row.id,
      messages: messages,
      selectIndex: row.selectIndex,
    );
  }
}
