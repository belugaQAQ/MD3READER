// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextContentPartImpl _$$TextContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$TextContentPartImpl(
  text: json['text'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$TextContentPartImplToJson(
  _$TextContentPartImpl instance,
) => <String, dynamic>{'text': instance.text, 'runtimeType': instance.$type};

_$ImageContentPartImpl _$$ImageContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$ImageContentPartImpl(
  url: json['url'] as String,
  mimeType: json['mimeType'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$ImageContentPartImplToJson(
  _$ImageContentPartImpl instance,
) => <String, dynamic>{
  'url': instance.url,
  'mimeType': instance.mimeType,
  'runtimeType': instance.$type,
};

_$DocumentContentPartImpl _$$DocumentContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$DocumentContentPartImpl(
  filename: json['filename'] as String,
  content: json['content'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$DocumentContentPartImplToJson(
  _$DocumentContentPartImpl instance,
) => <String, dynamic>{
  'filename': instance.filename,
  'content': instance.content,
  'runtimeType': instance.$type,
};

_$ReasoningContentPartImpl _$$ReasoningContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$ReasoningContentPartImpl(
  text: json['text'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$ReasoningContentPartImplToJson(
  _$ReasoningContentPartImpl instance,
) => <String, dynamic>{'text': instance.text, 'runtimeType': instance.$type};

_$ToolCallContentPartImpl _$$ToolCallContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$ToolCallContentPartImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  arguments: json['arguments'] as Map<String, dynamic>,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$ToolCallContentPartImplToJson(
  _$ToolCallContentPartImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'arguments': instance.arguments,
  'runtimeType': instance.$type,
};

_$ToolResultContentPartImpl _$$ToolResultContentPartImplFromJson(
  Map<String, dynamic> json,
) => _$ToolResultContentPartImpl(
  toolCallId: json['toolCallId'] as String,
  content: json['content'] as String,
  isError: json['isError'] as bool? ?? false,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$ToolResultContentPartImplToJson(
  _$ToolResultContentPartImpl instance,
) => <String, dynamic>{
  'toolCallId': instance.toolCallId,
  'content': instance.content,
  'isError': instance.isError,
  'runtimeType': instance.$type,
};

_$UIMessageImpl _$$UIMessageImplFromJson(Map<String, dynamic> json) =>
    _$UIMessageImpl(
      id: json['id'] as String,
      role: $enumDecode(_$MessageRoleEnumMap, json['role']),
      content: (json['content'] as List<dynamic>)
          .map((e) => ContentPart.fromJson(e as Map<String, dynamic>))
          .toList(),
      modelId: json['modelId'] as String?,
      inputTokens: (json['inputTokens'] as num?)?.toInt(),
      outputTokens: (json['outputTokens'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      annotations: json['annotations'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$UIMessageImplToJson(_$UIMessageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': _$MessageRoleEnumMap[instance.role]!,
      'content': instance.content,
      'modelId': instance.modelId,
      'inputTokens': instance.inputTokens,
      'outputTokens': instance.outputTokens,
      'createdAt': instance.createdAt?.toIso8601String(),
      'annotations': instance.annotations,
    };

const _$MessageRoleEnumMap = {
  MessageRole.user: 'user',
  MessageRole.assistant: 'assistant',
  MessageRole.system: 'system',
  MessageRole.tool: 'tool',
};
