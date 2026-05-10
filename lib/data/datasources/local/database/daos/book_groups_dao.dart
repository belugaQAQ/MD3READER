import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/book_groups_table.dart';

part 'book_groups_dao.g.dart';

@DriftAccessor(tables: [BookGroupsTable])
class BookGroupsDao extends DatabaseAccessor<AppDatabase>
    with _$BookGroupsDaoMixin {
  BookGroupsDao(super.db);

  Future<List<BookGroup>> getAllGroups() => (select(bookGroupsTable)
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .get();

  Stream<List<BookGroup>> watchAllGroups() => (select(bookGroupsTable)
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .watch();

  Future<BookGroup> getGroupById(int id) =>
      (select(bookGroupsTable)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertGroup(BookGroupsTableCompanion group) =>
      into(bookGroupsTable).insert(group);

  Future<bool> updateGroup(BookGroupsTableCompanion group) =>
      update(bookGroupsTable).replace(group);

  Future<int> deleteGroup(int id) =>
      (delete(bookGroupsTable)..where((t) => t.id.equals(id))).go();
}
