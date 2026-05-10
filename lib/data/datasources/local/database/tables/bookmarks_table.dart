import 'package:drift/drift.dart';
import 'books_table.dart';

@DataClassName('Bookmark')
class BookmarksTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(BooksTable, #id)();
  IntColumn get chapterIndex => integer()();
  IntColumn get pageIndex => integer()();
  IntColumn get charOffset => integer().withDefault(const Constant(0))();
  TextColumn get selectedText => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
