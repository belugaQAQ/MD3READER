// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_chunk.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageChunkImpl _$$MessageChunkImplFromJson(Map<String, dynamic> json) =>
    _$MessageChunkImpl(
      delta: json['delta'] as String?,
      parts: (json['parts'] as List<dynamic>?)
          ?.map((e) => UIMessagePart.fromJson(e as Map<String, dynamic>))
          .toList(),
      reasoningDelta: json['reasoningDelta'] as String?,
      toolCallId: json['toolCallId'] as String?,
      toolCallName: json['toolCallName'] as String?,
      toolCallInput: json['toolCallInput'] as Map<String, dynamic>?,
      toolCallOutput: json['toolCallOutput'] as String?,
      isFinished: json['isFinished'] as bool? ?? false,
      tokenUsage: json['tokenUsage'] == null
          ? null
          : TokenUsage.fromJson(json['tokenUsage'] as Map<String, dynamic>),
      modelId: json['modelId'] as String?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$MessageChunkImplToJson(_$MessageChunkImpl instance) =>
    <String, dynamic>{
      'delta': instance.delta,
      'parts': instance.parts,
      'reasoningDelta': instance.reasoningDelta,
      'toolCallId': instance.toolCallId,
      'toolCallName': instance.toolCallName,
      'toolCallInput': instance.toolCallInput,
      'toolCallOutput': instance.toolCallOutput,
      'isFinished': instance.isFinished,
      'tokenUsage': instance.tokenUsage,
      'modelId': instance.modelId,
      'error': instance.error,
    };
