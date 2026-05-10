import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/book_groups_dao.dart';
import '../providers/database_provider.dart';

final bookGroupRepositoryProvider = Provider<BookGroupRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return BookGroupRepository(db.bookGroupsDao);
});

class BookGroupRepository {
  final BookGroupsDao _dao;
  BookGroupRepository(this._dao);

  Future<List<BookGroup>> getAllGroups() => _dao.getAllGroups();
  Stream<List<BookGroup>> watchAllGroups() => _dao.watchAllGroups();
  Future<BookGroup> getGroupById(int id) => _dao.getGroupById(id);
  Future<int> insertGroup(BookGroupsTableCompanion group) =>
      _dao.insertGroup(group);
  Future<bool> updateGroup(BookGroupsTableCompanion group) =>
      _dao.updateGroup(group);
  Future<int> deleteGroup(int id) => _dao.deleteGroup(id);
}
