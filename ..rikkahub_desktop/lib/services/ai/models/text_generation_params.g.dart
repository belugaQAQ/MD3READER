// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_generation_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextGenerationParamsImpl _$$TextGenerationParamsImplFromJson(
  Map<String, dynamic> json,
) => _$TextGenerationParamsImpl(
  modelId: json['modelId'] as String?,
  temperature: (json['temperature'] as num?)?.toDouble(),
  topP: (json['topP'] as num?)?.toDouble(),
  maxTokens: (json['maxTokens'] as num?)?.toInt(),
  thinkingBudget: (json['thinkingBudget'] as num?)?.toInt(),
  stopSequences: (json['stopSequences'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  contextSize: (json['contextSize'] as num?)?.toInt(),
);

Map<String, dynamic> _$$TextGenerationParamsImplToJson(
  _$TextGenerationParamsImpl instance,
) => <String, dynamic>{
  'modelId': instance.modelId,
  'temperature': instance.temperature,
  'topP': instance.topP,
  'maxTokens': instance.maxTokens,
  'thinkingBudget': instance.thinkingBudget,
  'stopSequences': instance.stopSequences,
  'contextSize': instance.contextSize,
};
