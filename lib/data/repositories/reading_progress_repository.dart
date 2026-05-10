import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/reading_progress_dao.dart';
import '../providers/database_provider.dart';

final readingProgressRepositoryProvider =
    Provider<ReadingProgressRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ReadingProgressRepository(db.readingProgressDao);
});

class ReadingProgressRepository {
  final ReadingProgressDao _dao;
  ReadingProgressRepository(this._dao);

  Future<ReadingProgress?> getProgress(int bookId) =>
      _dao.getProgress(bookId);
  Stream<ReadingProgress?> watchProgress(int bookId) =>
      _dao.watchProgress(bookId);
  Future<int> insertProgress(ReadingProgressTableCompanion progress) =>
      _dao.insertProgress(progress);
  Future<bool> updateProgress(ReadingProgressTableCompanion progress) =>
      _dao.updateProgress(progress);
  Future<void> upsertProgress(ReadingProgressTableCompanion progress) =>
      _dao.upsertProgress(progress);
  Future<int> deleteProgress(int bookId) => _dao.deleteProgress(bookId);
}
