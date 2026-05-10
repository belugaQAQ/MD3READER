import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart' as db;
import '../datasources/local/database/app_database.dart' show appDatabaseProvider;

class FavoriteItem {
  final String id;
  final String conversationId;
  final String messageId;
  final DateTime createdAt;

  const FavoriteItem({
    required this.id,
    required this.conversationId,
    required this.messageId,
    required this.createdAt,
  });
}

final favoriteRepositoryProvider = Provider<FavoriteRepository>((ref) {
  return FavoriteRepository(ref.watch(appDatabaseProvider));
});

class FavoriteRepository {
  final db.AppDatabase _db;

  FavoriteRepository(this._db);

  Future<List<FavoriteItem>> getAllFavorites() async {
    final rows = await (_db.select(_db.favorites)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return rows.map(_rowToFavoriteItem).toList();
  }

  Future<FavoriteItem?> getFavoriteById(String id) async {
    final row = await (_db.select(_db.favorites)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToFavoriteItem(row);
  }

  Future<FavoriteItem> createFavorite({
    required String id,
    required String conversationId,
    required String messageId,
  }) async {
    final now = DateTime.now();
    final companion = db.FavoritesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      messageId: Value(messageId),
      createdAt: Value(now),
    );
    await _db.into(_db.favorites).insert(companion);
    return FavoriteItem(
      id: id,
      conversationId: conversationId,
      messageId: messageId,
      createdAt: now,
    );
  }

  Future<bool> deleteFavorite(String id) async {
    return (await (_db.delete(_db.favorites)..where((t) => t.id.equals(id))).go()) > 0;
  }

  Future<bool> deleteFavoriteByMessage(String conversationId, String messageId) async {
    return (await (_db.delete(_db.favorites)
          ..where((t) =>
              t.conversationId.equals(conversationId) & t.messageId.equals(messageId)))
        .go()) >
        0;
  }

  Future<List<FavoriteItem>> getFavoritesByConversation(String conversationId) async {
    final rows = await (_db.select(_db.favorites)
          ..where((t) => t.conversationId.equals(conversationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return rows.map(_rowToFavoriteItem).toList();
  }

  Future<bool> isFavorited(String conversationId, String messageId) async {
    final count = await (_db.selectOnly(_db.favorites)
          ..addColumns([_db.favorites.id.count()])
          ..where(_db.favorites.conversationId
              .equals(conversationId)
              & _db.favorites.messageId.equals(messageId)))
        .getSingle();
    final result = count.read(_db.favorites.id.count());
    return (result ?? 0) > 0;
  }

  FavoriteItem _rowToFavoriteItem(db.Favorite row) {
    return FavoriteItem(
      id: row.id,
      conversationId: row.conversationId,
      messageId: row.messageId,
      createdAt: row.createdAt,
    );
  }
}
