// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tts_provider_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TtsProviderSettingImpl _$$TtsProviderSettingImplFromJson(
  Map<String, dynamic> json,
) => _$TtsProviderSettingImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  providerType: $enumDecode(_$TtsProviderTypeEnumMap, json['providerType']),
  apiKey: json['apiKey'] as String? ?? '',
  apiUrl: json['apiUrl'] as String? ?? '',
  defaultVoice: json['defaultVoice'] as String? ?? 'alloy',
  format: json['format'] as String? ?? 'mp3',
  speed: (json['speed'] as num?)?.toDouble() ?? 1.0,
  isEnabled: json['isEnabled'] as bool? ?? false,
  extraParams: json['extraParams'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$TtsProviderSettingImplToJson(
  _$TtsProviderSettingImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'providerType': _$TtsProviderTypeEnumMap[instance.providerType]!,
  'apiKey': instance.apiKey,
  'apiUrl': instance.apiUrl,
  'defaultVoice': instance.defaultVoice,
  'format': instance.format,
  'speed': instance.speed,
  'isEnabled': instance.isEnabled,
  'extraParams': instance.extraParams,
};

const _$TtsProviderTypeEnumMap = {
  TtsProviderType.openai: 'openai',
  TtsProviderType.google: 'google',
  TtsProviderType.system: 'system',
};
