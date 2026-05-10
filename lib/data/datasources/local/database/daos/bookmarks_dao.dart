import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/bookmarks_table.dart';

part 'bookmarks_dao.g.dart';

@DriftAccessor(tables: [BookmarksTable])
class BookmarksDao extends DatabaseAccessor<AppDatabase>
    with _$BookmarksDaoMixin {
  BookmarksDao(super.db);

  Future<List<Bookmark>> getBookmarksByBook(int bookId) =>
      (select(bookmarksTable)..where((t) => t.bookId.equals(bookId))).get();

  Stream<List<Bookmark>> watchBookmarksByBook(int bookId) =>
      (select(bookmarksTable)..where((t) => t.bookId.equals(bookId))).watch();

  Future<Bookmark> getBookmarkById(int id) =>
      (select(bookmarksTable)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertBookmark(BookmarksTableCompanion bookmark) =>
      into(bookmarksTable).insert(bookmark);

  Future<bool> updateBookmark(BookmarksTableCompanion bookmark) =>
      update(bookmarksTable).replace(bookmark);

  Future<int> deleteBookmark(int id) =>
      (delete(bookmarksTable)..where((t) => t.id.equals(id))).go();

  Future<int> deleteBookmarksByBook(int bookId) =>
      (delete(bookmarksTable)..where((t) => t.bookId.equals(bookId))).go();

  Future<List<Bookmark>> getAllBookmarks() =>
      (select(bookmarksTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();

  Stream<List<Bookmark>> watchAllBookmarks() =>
      (select(bookmarksTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
}
