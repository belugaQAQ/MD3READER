import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/books_table.dart';

part 'books_dao.g.dart';

@DriftAccessor(tables: [BooksTable])
class BooksDao extends DatabaseAccessor<AppDatabase> with _$BooksDaoMixin {
  BooksDao(super.db);

  Future<List<Book>> getAllBooks() => (select(booksTable)
        ..where((t) => t.isDeleted.equals(false))
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .get();

  Future<List<Book>> getBooksByGroup(int groupId) => (select(booksTable)
        ..where((t) => t.groupId.equals(groupId) & t.isDeleted.equals(false)))
      .get();

  Stream<List<Book>> watchAllBooks() => (select(booksTable)
        ..where((t) => t.isDeleted.equals(false))
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .watch();

  Future<Book?> getBookById(int id) =>
      (select(booksTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertBook(BooksTableCompanion book) =>
      into(booksTable).insert(book);

  Future<bool> updateBook(BooksTableCompanion book) =>
      update(booksTable).replace(book);

  Future<void> deleteBook(int id) =>
      (update(booksTable)..where((t) => t.id.equals(id)))
          .write(const BooksTableCompanion(isDeleted: Value(true)));

  Future<void> updateLastRead(int id) =>
      (update(booksTable)..where((t) => t.id.equals(id)))
          .write(BooksTableCompanion(lastReadAt: Value(DateTime.now())));

  Future<List<Book>> searchBooks(String query) => (select(booksTable)
        ..where((t) => t.title.like('%$query%') | t.author.like('%$query%')))
      .get();
}
