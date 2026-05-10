// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiKeyConfigImpl _$$ApiKeyConfigImplFromJson(Map<String, dynamic> json) =>
    _$ApiKeyConfigImpl(
      key: json['key'] as String,
      isEnabled: json['isEnabled'] as bool? ?? true,
    );

Map<String, dynamic> _$$ApiKeyConfigImplToJson(_$ApiKeyConfigImpl instance) =>
    <String, dynamic>{'key': instance.key, 'isEnabled': instance.isEnabled};

_$CustomHeaderImpl _$$CustomHeaderImplFromJson(Map<String, dynamic> json) =>
    _$CustomHeaderImpl(
      name: json['name'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$$CustomHeaderImplToJson(_$CustomHeaderImpl instance) =>
    <String, dynamic>{'name': instance.name, 'value': instance.value};

_$ProviderSettingImpl _$$ProviderSettingImplFromJson(
  Map<String, dynamic> json,
) => _$ProviderSettingImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  type: json['type'] as String,
  apiUrl: json['apiUrl'] as String,
  apiKeys: (json['apiKeys'] as List<dynamic>)
      .map((e) => ApiKeyConfig.fromJson(e as Map<String, dynamic>))
      .toList(),
  currentKeyIndex: (json['currentKeyIndex'] as num?)?.toInt() ?? 0,
  customHeaders:
      (json['customHeaders'] as List<dynamic>?)
          ?.map((e) => CustomHeader.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  customBody: json['customBody'] as String?,
  streamOutput: json['streamOutput'] as bool? ?? true,
  useResponsesApi: json['useResponsesApi'] as bool? ?? false,
  connectTimeout: json['connectTimeout'] == null
      ? const Duration(seconds: 60)
      : Duration(microseconds: (json['connectTimeout'] as num).toInt()),
  receiveTimeout: json['receiveTimeout'] == null
      ? const Duration(seconds: 120)
      : Duration(microseconds: (json['receiveTimeout'] as num).toInt()),
);

Map<String, dynamic> _$$ProviderSettingImplToJson(
  _$ProviderSettingImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'apiUrl': instance.apiUrl,
  'apiKeys': instance.apiKeys,
  'currentKeyIndex': instance.currentKeyIndex,
  'customHeaders': instance.customHeaders,
  'customBody': instance.customBody,
  'streamOutput': instance.streamOutput,
  'useResponsesApi': instance.useResponsesApi,
  'connectTimeout': instance.connectTimeout.inMicroseconds,
  'receiveTimeout': instance.receiveTimeout.inMicroseconds,
};
