import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/reading_progress_table.dart';

part 'reading_progress_dao.g.dart';

@DriftAccessor(tables: [ReadingProgressTable])
class ReadingProgressDao extends DatabaseAccessor<AppDatabase>
    with _$ReadingProgressDaoMixin {
  ReadingProgressDao(super.db);

  Future<ReadingProgress?> getProgress(int bookId) =>
      (select(readingProgressTable)..where((t) => t.bookId.equals(bookId)))
          .getSingleOrNull();

  Stream<ReadingProgress?> watchProgress(int bookId) =>
      (select(readingProgressTable)..where((t) => t.bookId.equals(bookId)))
          .watchSingleOrNull();

  Future<int> insertProgress(ReadingProgressTableCompanion progress) =>
      into(readingProgressTable).insert(progress);

  Future<bool> updateProgress(ReadingProgressTableCompanion progress) =>
      update(readingProgressTable).replace(progress);

  Future<void> upsertProgress(ReadingProgressTableCompanion progress) =>
      into(readingProgressTable).insertOnConflictUpdate(progress);

  Future<int> deleteProgress(int bookId) =>
      (delete(readingProgressTable)..where((t) => t.bookId.equals(bookId)))
          .go();
}
