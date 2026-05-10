import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/bookmark_repository.dart';
import '../../../data/repositories/book_repository.dart';

/// 指定书籍的书签列表
final bookmarksForBookProvider =
    StreamProvider.family<List<Bookmark>, int>((ref, bookId) {
  final repo = ref.watch(bookmarkRepositoryProvider);
  return repo.watchBookmarksByBook(bookId);
});

/// 所有书签列表
final allBookmarksProvider = StreamProvider<List<Bookmark>>((ref) {
  final repo = ref.watch(bookmarkRepositoryProvider);
  return repo.watchAllBookmarks();
});

/// 书签操作 Provider
final bookmarkActionsProvider = Provider<BookmarkActions>((ref) {
  return BookmarkActions(
    ref.watch(bookmarkRepositoryProvider),
    ref.watch(bookRepositoryProvider),
  );
});

class BookmarkActions {
  final BookmarkRepository _bookmarkRepo;
  final BookRepository _bookRepo;

  BookmarkActions(this._bookmarkRepo, this._bookRepo);

  /// 添加书签
  Future<int> addBookmark({
    required int bookId,
    required int chapterIndex,
    required int pageIndex,
    int charOffset = 0,
    required String selectedText,
    String? note,
  }) async {
    return await _bookmarkRepo.insertBookmark(BookmarksTableCompanion.insert(
      bookId: bookId,
      chapterIndex: chapterIndex,
      pageIndex: pageIndex,
      charOffset: Value(charOffset),
      selectedText: selectedText,
      note: Value(note),
    ));
  }

  /// 删除书签
  Future<int> deleteBookmark(int id) async {
    return await _bookmarkRepo.deleteBookmark(id);
  }

  /// 获取书签对应的书籍信息
  Future<Book?> getBookForBookmark(Bookmark bookmark) async {
    try {
      return await _bookRepo.getBookById(bookmark.bookId);
    } catch (_) {
      return null;
    }
  }
}
