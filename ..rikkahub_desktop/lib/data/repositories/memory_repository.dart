import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart' as db;
import '../datasources/local/database/app_database.dart' show appDatabaseProvider;

class Memory {
  final String id;
  final String content;
  final List<String> keywords;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Memory({
    required this.id,
    required this.content,
    required this.keywords,
    required this.createdAt,
    required this.updatedAt,
  });
}

final memoryRepositoryProvider = Provider<MemoryRepository>((ref) {
  return MemoryRepository(ref.watch(appDatabaseProvider));
});

class MemoryRepository {
  final db.AppDatabase _db;

  MemoryRepository(this._db);

  Future<List<Memory>> getAllMemories() async {
    final rows = await (_db.select(_db.memories)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
    return rows.map(_rowToMemory).toList();
  }

  Future<Memory?> getMemoryById(String id) async {
    final row = await (_db.select(_db.memories)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToMemory(row);
  }

  Future<Memory> createMemory({
    required String id,
    required String content,
    required List<String> keywords,
  }) async {
    final now = DateTime.now();
    final keywordsJson = jsonEncode(keywords);
    final companion = db.MemoriesCompanion(
      id: Value(id),
      content: Value(content),
      keywords: Value(keywordsJson),
      createdAt: Value(now),
      updatedAt: Value(now),
    );
    await _db.into(_db.memories).insert(companion);
    return Memory(
      id: id,
      content: content,
      keywords: keywords,
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<bool> updateMemory({
    required String id,
    String? content,
    List<String>? keywords,
  }) async {
    final existing = await getMemoryById(id);
    if (existing == null) return false;
    final companion = db.MemoriesCompanion(
      content: Value(content ?? existing.content),
      keywords: Value(jsonEncode(keywords ?? existing.keywords)),
      updatedAt: Value(DateTime.now()),
    );
    return (await (_db.update(_db.memories)..where((t) => t.id.equals(id))).write(companion)) >
        0;
  }

  Future<bool> deleteMemory(String id) async {
    return (await (_db.delete(_db.memories)..where((t) => t.id.equals(id))).go()) > 0;
  }

  Future<List<Memory>> searchMemoriesByKeyword(String keyword) async {
    final allMemories = await getAllMemories();
    return allMemories
        .where((m) =>
            m.keywords.any((k) => k.toLowerCase().contains(keyword.toLowerCase())) ||
            m.content.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  Memory _rowToMemory(db.Memory row) {
    final List<dynamic> keywordsJson = jsonDecode(row.keywords);
    final keywords = keywordsJson.cast<String>();
    return Memory(
      id: row.id,
      content: row.content,
      keywords: keywords,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
