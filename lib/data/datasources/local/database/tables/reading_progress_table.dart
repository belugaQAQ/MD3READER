import 'package:drift/drift.dart';
import 'books_table.dart';

@DataClassName('ReadingProgress')
class ReadingProgressTable extends Table {
  IntColumn get bookId => integer().references(BooksTable, #id)();
  IntColumn get chapterIndex => integer().withDefault(const Constant(0))();
  IntColumn get pageIndex => integer().withDefault(const Constant(0))();
  RealColumn get progress => real().withDefault(const Constant(0.0))();
  IntColumn get charOffset => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column> get primaryKey => {bookId};
}
