// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextPartImpl _$$TextPartImplFromJson(Map<String, dynamic> json) =>
    _$TextPartImpl(
      content: json['content'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$TextPartImplToJson(_$TextPartImpl instance) =>
    <String, dynamic>{'content': instance.content, 'type': instance.$type};

_$ImagePartImpl _$$ImagePartImplFromJson(Map<String, dynamic> json) =>
    _$ImagePartImpl(
      url: json['url'] as String,
      base64: json['base64'] as String?,
      mimeType: json['mimeType'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$ImagePartImplToJson(_$ImagePartImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'base64': instance.base64,
      'mimeType': instance.mimeType,
      'type': instance.$type,
    };

_$VideoPartImpl _$$VideoPartImplFromJson(Map<String, dynamic> json) =>
    _$VideoPartImpl(url: json['url'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$$VideoPartImplToJson(_$VideoPartImpl instance) =>
    <String, dynamic>{'url': instance.url, 'type': instance.$type};

_$AudioPartImpl _$$AudioPartImplFromJson(Map<String, dynamic> json) =>
    _$AudioPartImpl(url: json['url'] as String, $type: json['type'] as String?);

Map<String, dynamic> _$$AudioPartImplToJson(_$AudioPartImpl instance) =>
    <String, dynamic>{'url': instance.url, 'type': instance.$type};

_$DocumentPartImpl _$$DocumentPartImplFromJson(Map<String, dynamic> json) =>
    _$DocumentPartImpl(
      fileName: json['fileName'] as String,
      mimeType: json['mimeType'] as String,
      content: json['content'] as String,
      pageCount: (json['pageCount'] as num?)?.toInt(),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$DocumentPartImplToJson(_$DocumentPartImpl instance) =>
    <String, dynamic>{
      'fileName': instance.fileName,
      'mimeType': instance.mimeType,
      'content': instance.content,
      'pageCount': instance.pageCount,
      'type': instance.$type,
    };

_$ReasoningPartImpl _$$ReasoningPartImplFromJson(Map<String, dynamic> json) =>
    _$ReasoningPartImpl(
      text: json['text'] as String,
      signatures: (json['signatures'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$ReasoningPartImplToJson(_$ReasoningPartImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'signatures': instance.signatures,
      'type': instance.$type,
    };

_$ToolPartImpl _$$ToolPartImplFromJson(Map<String, dynamic> json) =>
    _$ToolPartImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      input: json['input'] as Map<String, dynamic>,
      output: json['output'] as String?,
      approvalState:
          $enumDecodeNullable(
            _$ToolApprovalStateEnumMap,
            json['approvalState'],
          ) ??
          ToolApprovalState.auto,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$ToolPartImplToJson(_$ToolPartImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'input': instance.input,
      'output': instance.output,
      'approvalState': _$ToolApprovalStateEnumMap[instance.approvalState]!,
      'type': instance.$type,
    };

const _$ToolApprovalStateEnumMap = {
  ToolApprovalState.auto: 'auto',
  ToolApprovalState.pending: 'pending',
  ToolApprovalState.approved: 'approved',
  ToolApprovalState.denied: 'denied',
  ToolApprovalState.answered: 'answered',
};

_$TokenUsageImpl _$$TokenUsageImplFromJson(Map<String, dynamic> json) =>
    _$TokenUsageImpl(
      promptTokens: (json['promptTokens'] as num?)?.toInt(),
      completionTokens: (json['completionTokens'] as num?)?.toInt(),
      totalTokens: (json['totalTokens'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TokenUsageImplToJson(_$TokenUsageImpl instance) =>
    <String, dynamic>{
      'promptTokens': instance.promptTokens,
      'completionTokens': instance.completionTokens,
      'totalTokens': instance.totalTokens,
    };

_$UIMessageImpl _$$UIMessageImplFromJson(Map<String, dynamic> json) =>
    _$UIMessageImpl(
      id: json['id'] as String,
      role: $enumDecode(_$MessageRoleEnumMap, json['role']),
      parts: (json['parts'] as List<dynamic>)
          .map((e) => UIMessagePart.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      finishedAt: json['finishedAt'] == null
          ? null
          : DateTime.parse(json['finishedAt'] as String),
      modelId: json['modelId'] as String?,
      usage: json['usage'] == null
          ? null
          : TokenUsage.fromJson(json['usage'] as Map<String, dynamic>),
      translation: json['translation'] as String?,
    );

Map<String, dynamic> _$$UIMessageImplToJson(_$UIMessageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': _$MessageRoleEnumMap[instance.role]!,
      'parts': instance.parts,
      'createdAt': instance.createdAt?.toIso8601String(),
      'finishedAt': instance.finishedAt?.toIso8601String(),
      'modelId': instance.modelId,
      'usage': instance.usage,
      'translation': instance.translation,
    };

const _$MessageRoleEnumMap = {
  MessageRole.system: 'system',
  MessageRole.user: 'user',
  MessageRole.assistant: 'assistant',
  MessageRole.tool: 'tool',
};
