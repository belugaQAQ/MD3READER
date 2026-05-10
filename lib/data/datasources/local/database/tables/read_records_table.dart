import 'package:drift/drift.dart';
import 'books_table.dart';

@DataClassName('ReadRecord')
class ReadRecordsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(BooksTable, #id)();
  TextColumn get date => text()();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  IntColumn get startChapter => integer().withDefault(const Constant(0))();
  IntColumn get endChapter => integer().withDefault(const Constant(0))();
}
