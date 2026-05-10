import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/read_records_table.dart';

part 'read_records_dao.g.dart';

@DriftAccessor(tables: [ReadRecordsTable])
class ReadRecordsDao extends DatabaseAccessor<AppDatabase>
    with _$ReadRecordsDaoMixin {
  ReadRecordsDao(super.db);

  Future<List<ReadRecord>> getRecordsByBook(int bookId) =>
      (select(readRecordsTable)..where((t) => t.bookId.equals(bookId))).get();

  Future<List<ReadRecord>> getRecordsByDate(String date) =>
      (select(readRecordsTable)..where((t) => t.date.equals(date))).get();

  Stream<List<ReadRecord>> watchRecordsByBook(int bookId) =>
      (select(readRecordsTable)..where((t) => t.bookId.equals(bookId)))
          .watch();

  Future<int> insertRecord(ReadRecordsTableCompanion record) =>
      into(readRecordsTable).insert(record);

  Future<bool> updateRecord(ReadRecordsTableCompanion record) =>
      update(readRecordsTable).replace(record);

  Future<int> deleteRecord(int id) =>
      (delete(readRecordsTable)..where((t) => t.id.equals(id))).go();

  Future<int> deleteRecordsByBook(int bookId) =>
      (delete(readRecordsTable)..where((t) => t.bookId.equals(bookId))).go();
}
