import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/assistant.dart';
import '../datasources/local/database/app_database.dart' as db;
import '../datasources/local/database/app_database.dart' show appDatabaseProvider;

final assistantRepositoryProvider = Provider<AssistantRepository>((ref) {
  return AssistantRepository(ref.watch(appDatabaseProvider));
});

class AssistantRepository {
  final db.AppDatabase _db;

  AssistantRepository(this._db);

  Future<List<Assistant>> getAllAssistants() async {
    final rows = await (_db.select(_db.assistants)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .get();
    return rows.map(_rowToAssistant).toList();
  }

  Future<Assistant?> getAssistantById(String id) async {
    final row = await (_db.select(_db.assistants)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToAssistant(row);
  }

  Future<Assistant> insertAssistant(Assistant assistant) async {
    final now = DateTime.now();
    final companion = db.AssistantsCompanion(
      id: Value(assistant.id),
      name: Value(assistant.name),
      description: Value(assistant.description),
      systemPrompt: Value(assistant.systemPrompt),
      temperature: Value(assistant.temperature ?? 0.7),
      contextSize: Value(assistant.contextMessageSize),
      modelId: Value(assistant.modelId ?? ''),
      avatarPath: Value(assistant.avatar ?? ''),
      enableMemory: Value(assistant.enableMemory),
      enableRegexTransform: Value(false),
      createdAt: Value(now),
      updatedAt: Value(now),
    );
    await _db.into(_db.assistants).insert(companion);
    return assistant.copyWith(createdAt: now, updatedAt: now);
  }

  Future<Assistant> updateAssistant(Assistant assistant) async {
    final now = DateTime.now();
    final companion = db.AssistantsCompanion(
      name: Value(assistant.name),
      description: Value(assistant.description),
      systemPrompt: Value(assistant.systemPrompt),
      temperature: Value(assistant.temperature ?? 0.7),
      contextSize: Value(assistant.contextMessageSize),
      modelId: Value(assistant.modelId ?? ''),
      avatarPath: Value(assistant.avatar ?? ''),
      enableMemory: Value(assistant.enableMemory),
      enableRegexTransform: Value(false),
      updatedAt: Value(now),
    );
    await (_db.update(_db.assistants)..where((t) => t.id.equals(assistant.id)))
        .write(companion);
    return assistant.copyWith(updatedAt: now);
  }

  Future<bool> deleteAssistant(String id) async {
    return (await (_db.delete(_db.assistants)..where((t) => t.id.equals(id))).go()) >
        0;
  }

  Future<Assistant?> getDefaultAssistant() async {
    final row = await (_db.select(_db.assistants)..limit(1))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToAssistant(row);
  }

  Assistant _rowToAssistant(db.Assistant row) {
    return Assistant(
      id: row.id,
      name: row.name,
      description: row.description,
      systemPrompt: row.systemPrompt,
      temperature: row.temperature,
      contextMessageSize: row.contextSize,
      modelId: row.modelId.isNotEmpty ? row.modelId : null,
      avatar: (row.avatarPath?.isNotEmpty ?? false) ? row.avatarPath : null,
      enableMemory: row.enableMemory,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }
}
