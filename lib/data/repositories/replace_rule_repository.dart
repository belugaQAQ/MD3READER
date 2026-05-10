import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/replace_rules_dao.dart';
import '../providers/database_provider.dart';

final replaceRuleRepositoryProvider = Provider<ReplaceRuleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ReplaceRuleRepository(db.replaceRulesDao);
});

class ReplaceRuleRepository {
  final ReplaceRulesDao _dao;
  ReplaceRuleRepository(this._dao);

  Future<List<ReplaceRule>> getAllRules() => _dao.getAllRules();
  Stream<List<ReplaceRule>> watchAllRules() => _dao.watchAllRules();
  Future<List<ReplaceRule>> getEnabledRules() => _dao.getEnabledRules();
  Future<ReplaceRule> getRuleById(int id) => _dao.getRuleById(id);
  Future<int> insertRule(ReplaceRulesTableCompanion rule) =>
      _dao.insertRule(rule);
  Future<bool> updateRule(ReplaceRulesTableCompanion rule) =>
      _dao.updateRule(rule);
  Future<int> deleteRule(int id) => _dao.deleteRule(id);
}
