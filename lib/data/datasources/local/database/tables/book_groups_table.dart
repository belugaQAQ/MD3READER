import 'package:drift/drift.dart';

@DataClassName('BookGroup')
class BookGroupsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
  TextColumn get coverIds => text().withDefault(const Constant('[]'))();
}
