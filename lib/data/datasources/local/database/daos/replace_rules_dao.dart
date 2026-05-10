import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/replace_rules_table.dart';

part 'replace_rules_dao.g.dart';

@DriftAccessor(tables: [ReplaceRulesTable])
class ReplaceRulesDao extends DatabaseAccessor<AppDatabase>
    with _$ReplaceRulesDaoMixin {
  ReplaceRulesDao(super.db);

  Future<List<ReplaceRule>> getAllRules() => (select(replaceRulesTable)
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .get();

  Stream<List<ReplaceRule>> watchAllRules() => (select(replaceRulesTable)
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .watch();

  Future<List<ReplaceRule>> getEnabledRules() => (select(replaceRulesTable)
        ..where((t) => t.isEnabled.equals(true))
        ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)]))
      .get();

  Future<ReplaceRule> getRuleById(int id) =>
      (select(replaceRulesTable)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertRule(ReplaceRulesTableCompanion rule) =>
      into(replaceRulesTable).insert(rule);

  Future<bool> updateRule(ReplaceRulesTableCompanion rule) =>
      update(replaceRulesTable).replace(rule);

  Future<int> deleteRule(int id) =>
      (delete(replaceRulesTable)..where((t) => t.id.equals(id))).go();
}
