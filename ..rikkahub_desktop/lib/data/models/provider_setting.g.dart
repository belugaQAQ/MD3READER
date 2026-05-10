// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProviderSettingImpl _$$ProviderSettingImplFromJson(
  Map<String, dynamic> json,
) => _$ProviderSettingImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  type: $enumDecode(_$ProviderTypeEnumMap, json['type']),
  baseUrl: json['baseUrl'] as String,
  apiKey: json['apiKey'] as String,
  models:
      (json['models'] as List<dynamic>?)
          ?.map((e) => ModelConfig.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isEnabled: json['isEnabled'] as bool? ?? true,
  requestTimeout: (json['requestTimeout'] as num?)?.toInt() ?? 30,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$ProviderSettingImplToJson(
  _$ProviderSettingImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': _$ProviderTypeEnumMap[instance.type]!,
  'baseUrl': instance.baseUrl,
  'apiKey': instance.apiKey,
  'models': instance.models,
  'isEnabled': instance.isEnabled,
  'requestTimeout': instance.requestTimeout,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

const _$ProviderTypeEnumMap = {
  ProviderType.openai: 'openai',
  ProviderType.google: 'google',
  ProviderType.anthropic: 'anthropic',
  ProviderType.custom: 'custom',
};

_$ModelConfigImpl _$$ModelConfigImplFromJson(
  Map<String, dynamic> json,
) => _$ModelConfigImpl(
  id: json['id'] as String,
  modelId: json['modelId'] as String,
  displayName: json['displayName'] as String,
  type: $enumDecodeNullable(_$ModelTypeEnumMap, json['type']) ?? ModelType.chat,
  inputModalities:
      (json['inputModalities'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$ModalityEnumMap, e))
          .toList() ??
      const [Modality.text],
  outputModalities:
      (json['outputModalities'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$ModalityEnumMap, e))
          .toList() ??
      const [Modality.text],
  abilities:
      (json['abilities'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$ModelAbilityEnumMap, e))
          .toList() ??
      const [],
  contextLength: (json['contextLength'] as num?)?.toInt(),
  providerId: json['providerId'] as String?,
);

Map<String, dynamic> _$$ModelConfigImplToJson(_$ModelConfigImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'modelId': instance.modelId,
      'displayName': instance.displayName,
      'type': _$ModelTypeEnumMap[instance.type]!,
      'inputModalities': instance.inputModalities
          .map((e) => _$ModalityEnumMap[e]!)
          .toList(),
      'outputModalities': instance.outputModalities
          .map((e) => _$ModalityEnumMap[e]!)
          .toList(),
      'abilities': instance.abilities
          .map((e) => _$ModelAbilityEnumMap[e]!)
          .toList(),
      'contextLength': instance.contextLength,
      'providerId': instance.providerId,
    };

const _$ModelTypeEnumMap = {
  ModelType.chat: 'chat',
  ModelType.embedding: 'embedding',
  ModelType.image: 'image',
};

const _$ModalityEnumMap = {Modality.text: 'text', Modality.image: 'image'};

const _$ModelAbilityEnumMap = {
  ModelAbility.tool: 'tool',
  ModelAbility.reasoning: 'reasoning',
};
