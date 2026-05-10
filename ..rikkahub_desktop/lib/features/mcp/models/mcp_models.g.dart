// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcp_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$McpServerConfigImpl _$$McpServerConfigImplFromJson(
  Map<String, dynamic> json,
) => _$McpServerConfigImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  command: json['command'] as String,
  args:
      (json['args'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  env:
      (json['env'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
  autoStart: json['autoStart'] as bool? ?? false,
);

Map<String, dynamic> _$$McpServerConfigImplToJson(
  _$McpServerConfigImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'command': instance.command,
  'args': instance.args,
  'env': instance.env,
  'autoStart': instance.autoStart,
};

_$McpToolImpl _$$McpToolImplFromJson(Map<String, dynamic> json) =>
    _$McpToolImpl(
      name: json['name'] as String,
      description: json['description'] as String,
      inputSchema: json['inputSchema'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$McpToolImplToJson(_$McpToolImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'inputSchema': instance.inputSchema,
    };

_$McpResultImpl _$$McpResultImplFromJson(Map<String, dynamic> json) =>
    _$McpResultImpl(
      isSuccess: json['isSuccess'] as bool? ?? true,
      content: json['content'] as String?,
      textContents: (json['textContents'] as List<dynamic>?)
          ?.map((e) => McpTextContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      imageContents: (json['imageContents'] as List<dynamic>?)
          ?.map((e) => McpImageContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      isErrorResponse: json['isErrorResponse'] as bool?,
      error: json['error'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$McpResultImplToJson(_$McpResultImpl instance) =>
    <String, dynamic>{
      'isSuccess': instance.isSuccess,
      'content': instance.content,
      'textContents': instance.textContents,
      'imageContents': instance.imageContents,
      'isErrorResponse': instance.isErrorResponse,
      'error': instance.error,
      'metadata': instance.metadata,
    };

_$McpTextContentImpl _$$McpTextContentImplFromJson(Map<String, dynamic> json) =>
    _$McpTextContentImpl(
      type: json['type'] as String,
      text: json['text'] as String,
    );

Map<String, dynamic> _$$McpTextContentImplToJson(
  _$McpTextContentImpl instance,
) => <String, dynamic>{'type': instance.type, 'text': instance.text};

_$McpImageContentImpl _$$McpImageContentImplFromJson(
  Map<String, dynamic> json,
) => _$McpImageContentImpl(
  type: json['type'] as String,
  data: json['data'] as String,
  mimeType: json['mimeType'] as String,
);

Map<String, dynamic> _$$McpImageContentImplToJson(
  _$McpImageContentImpl instance,
) => <String, dynamic>{
  'type': instance.type,
  'data': instance.data,
  'mimeType': instance.mimeType,
};
