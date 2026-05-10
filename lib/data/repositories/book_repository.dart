import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/books_dao.dart';
import '../providers/database_provider.dart';

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return BookRepository(db.booksDao);
});

class BookRepository {
  final BooksDao _dao;
  BookRepository(this._dao);

  Stream<List<Book>> watchAllBooks() => _dao.watchAllBooks();
  Future<List<Book>> getAllBooks() => _dao.getAllBooks();
  Future<List<Book>> getBooksByGroup(int groupId) => _dao.getBooksByGroup(groupId);
  Future<Book?> getBookById(int id) => _dao.getBookById(id);
  Future<int> insertBook(BooksTableCompanion book) => _dao.insertBook(book);
  Future<bool> updateBook(BooksTableCompanion book) => _dao.updateBook(book);
  Future<void> deleteBook(int id) => _dao.deleteBook(id);
  Future<void> updateLastRead(int id) => _dao.updateLastRead(id);
  Future<List<Book>> searchBooks(String query) => _dao.searchBooks(query);
}
