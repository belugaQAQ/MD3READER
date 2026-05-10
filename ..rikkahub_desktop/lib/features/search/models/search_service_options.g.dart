// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_service_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchServiceOptionsImpl _$$SearchServiceOptionsImplFromJson(
  Map<String, dynamic> json,
) => _$SearchServiceOptionsImpl(
  apiKey: json['apiKey'] as String?,
  apiUrl: json['apiUrl'] as String?,
  maxResults: (json['maxResults'] as num?)?.toInt(),
  depth: (json['depth'] as num?)?.toInt(),
  model: json['model'] as String?,
  extraParams: json['extraParams'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$SearchServiceOptionsImplToJson(
  _$SearchServiceOptionsImpl instance,
) => <String, dynamic>{
  'apiKey': instance.apiKey,
  'apiUrl': instance.apiUrl,
  'maxResults': instance.maxResults,
  'depth': instance.depth,
  'model': instance.model,
  'extraParams': instance.extraParams,
};
