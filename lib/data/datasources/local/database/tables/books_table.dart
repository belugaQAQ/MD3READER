import 'package:drift/drift.dart';
import 'book_groups_table.dart';

@DataClassName('Book')
class BooksTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get author => text().withDefault(const Constant('未知'))();
  TextColumn get coverPath => text().nullable()();
  TextColumn get filePath => text().unique()();
  IntColumn get fileSize => integer()();
  TextColumn get format => text()();
  TextColumn get encoding => text().nullable()();
  IntColumn get groupId => integer().nullable().references(BookGroupsTable, #id)();
  DateTimeColumn get lastReadAt => dateTime().nullable()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}
