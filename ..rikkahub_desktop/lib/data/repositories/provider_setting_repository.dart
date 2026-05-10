import 'dart:convert';
import 'package:drift/drift.dart';
import '../datasources/local/database/app_database.dart';
import '../models/provider_setting.dart' as models;

class ProviderSettingRepository {
  final AppDatabase _db;

  ProviderSettingRepository(this._db);

  Future<List<models.ProviderSetting>> getAllProviderSettings() async {
    final rows = await _db.select(_db.providerSettings).get();
    return rows.map(_rowToModel).toList();
  }

  Future<models.ProviderSetting?> getProviderSettingById(String id) async {
    final row = await (_db.select(_db.providerSettings)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row != null ? _rowToModel(row) : null;
  }

  Future<models.ProviderSetting> insertProviderSetting(models.ProviderSetting setting) async {
    await _db.into(_db.providerSettings).insert(
      ProviderSettingsCompanion(
        id: Value(setting.id),
        name: Value(setting.name),
        type: Value(setting.type.name),
        baseUrl: Value(setting.baseUrl),
        apiKey: Value(setting.apiKey),
        modelsJson: Value(_encodeModels(setting.models)),
        isEnabled: Value(setting.isEnabled),
        requestTimeout: Value(setting.requestTimeout),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
    return setting.copyWith(
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Future<models.ProviderSetting> updateProviderSetting(models.ProviderSetting setting) async {
    await (_db.update(_db.providerSettings)
          ..where((t) => t.id.equals(setting.id)))
        .write(
      ProviderSettingsCompanion(
        name: Value(setting.name),
        type: Value(setting.type.name),
        baseUrl: Value(setting.baseUrl),
        apiKey: Value(setting.apiKey),
        modelsJson: Value(_encodeModels(setting.models)),
        isEnabled: Value(setting.isEnabled),
        requestTimeout: Value(setting.requestTimeout),
        updatedAt: Value(DateTime.now()),
      ),
    );
    return setting.copyWith(updatedAt: DateTime.now());
  }

  Future<bool> deleteProviderSetting(String id) async {
    final rows = await (_db.delete(_db.providerSettings)
          ..where((t) => t.id.equals(id)))
        .go();
    return rows > 0;
  }

  models.ProviderSetting _rowToModel(ProviderSetting row) {
    return models.ProviderSetting(
      id: row.id,
      name: row.name,
      type: models.ProviderType.values.firstWhere(
        (t) => t.name == row.type,
        orElse: () => models.ProviderType.custom,
      ),
      baseUrl: row.baseUrl,
      apiKey: row.apiKey,
      models: _decodeModels(row.modelsJson),
      isEnabled: row.isEnabled,
      requestTimeout: row.requestTimeout,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  String _encodeModels(List<models.ModelConfig> modelList) {
    final list = modelList.map((m) => {
      'id': m.id,
      'modelId': m.modelId,
      'displayName': m.displayName,
      'type': m.type.name,
      'inputModalities': m.inputModalities.map((e) => e.name).toList(),
      'outputModalities': m.outputModalities.map((e) => e.name).toList(),
      'abilities': m.abilities.map((e) => e.name).toList(),
      'contextLength': m.contextLength,
      'providerId': m.providerId,
    }).toList();
    return jsonEncode(list);
  }

  List<models.ModelConfig> _decodeModels(String jsonStr) {
    if (jsonStr.isEmpty) return [];
    try {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((item) {
        final map = item as Map<String, dynamic>;
        return models.ModelConfig(
          id: map['id'] ?? '',
          modelId: map['modelId'] ?? '',
          displayName: map['displayName'] ?? '',
          type: models.ModelType.values.firstWhere(
            (t) => t.name == map['type'],
            orElse: () => models.ModelType.chat,
          ),
          inputModalities: (map['inputModalities'] as List<dynamic>?)
              ?.map((e) => models.Modality.values.firstWhere(
                    (m) => m.name == e,
                    orElse: () => models.Modality.text,
                  ))
              .toList() ?? [models.Modality.text],
          outputModalities: (map['outputModalities'] as List<dynamic>?)
              ?.map((e) => models.Modality.values.firstWhere(
                    (m) => m.name == e,
                    orElse: () => models.Modality.text,
                  ))
              .toList() ?? [models.Modality.text],
          abilities: (map['abilities'] as List<dynamic>?)
              ?.map((e) => models.ModelAbility.values.firstWhere(
                    (a) => a.name == e,
                    orElse: () => models.ModelAbility.tool,
                  ))
              .toList() ?? [],
          contextLength: map['contextLength'],
          providerId: map['providerId'],
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }
}
