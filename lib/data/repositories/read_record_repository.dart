import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/read_records_dao.dart';
import '../providers/database_provider.dart';

final readRecordRepositoryProvider = Provider<ReadRecordRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ReadRecordRepository(db.readRecordsDao);
});

class ReadRecordRepository {
  final ReadRecordsDao _dao;
  ReadRecordRepository(this._dao);

  Future<List<ReadRecord>> getRecordsByBook(int bookId) =>
      _dao.getRecordsByBook(bookId);
  Future<List<ReadRecord>> getRecordsByDate(String date) =>
      _dao.getRecordsByDate(date);
  Stream<List<ReadRecord>> watchRecordsByBook(int bookId) =>
      _dao.watchRecordsByBook(bookId);
  Future<int> insertRecord(ReadRecordsTableCompanion record) =>
      _dao.insertRecord(record);
  Future<bool> updateRecord(ReadRecordsTableCompanion record) =>
      _dao.updateRecord(record);
  Future<int> deleteRecord(int id) => _dao.deleteRecord(id);
  Future<int> deleteRecordsByBook(int bookId) => _dao.deleteRecordsByBook(bookId);
}
