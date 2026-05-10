import 'package:drift/drift.dart';

@DataClassName('ReplaceRule')
class ReplaceRulesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get pattern => text()();
  TextColumn get replacement => text().withDefault(const Constant(''))();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get scope => text().nullable()();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
}
