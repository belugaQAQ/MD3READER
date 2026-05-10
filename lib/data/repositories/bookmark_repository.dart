import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/bookmarks_dao.dart';
import '../providers/database_provider.dart';

final bookmarkRepositoryProvider = Provider<BookmarkRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return BookmarkRepository(db.bookmarksDao);
});

class BookmarkRepository {
  final BookmarksDao _dao;
  BookmarkRepository(this._dao);

  Future<List<Bookmark>> getBookmarksByBook(int bookId) =>
      _dao.getBookmarksByBook(bookId);
  Stream<List<Bookmark>> watchBookmarksByBook(int bookId) =>
      _dao.watchBookmarksByBook(bookId);
  Future<Bookmark> getBookmarkById(int id) => _dao.getBookmarkById(id);
  Future<int> insertBookmark(BookmarksTableCompanion bookmark) =>
      _dao.insertBookmark(bookmark);
  Future<bool> updateBookmark(BookmarksTableCompanion bookmark) =>
      _dao.updateBookmark(bookmark);
  Future<int> deleteBookmark(int id) => _dao.deleteBookmark(id);
  Future<int> deleteBookmarksByBook(int bookId) =>
      _dao.deleteBookmarksByBook(bookId);
  Future<List<Bookmark>> getAllBookmarks() => _dao.getAllBookmarks();
  Stream<List<Bookmark>> watchAllBookmarks() => _dao.watchAllBookmarks();
}
