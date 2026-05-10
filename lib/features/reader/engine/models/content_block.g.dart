// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_block.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextBlockImpl _$$TextBlockImplFromJson(Map<String, dynamic> json) =>
    _$TextBlockImpl(
      json['content'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$TextBlockImplToJson(_$TextBlockImpl instance) =>
    <String, dynamic>{
      'content': instance.content,
      'runtimeType': instance.$type,
    };

_$ImageBlockImpl _$$ImageBlockImplFromJson(Map<String, dynamic> json) =>
    _$ImageBlockImpl(
      json['path'] as String,
      json['alt'] as String?,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$ImageBlockImplToJson(_$ImageBlockImpl instance) =>
    <String, dynamic>{
      'path': instance.path,
      'alt': instance.alt,
      'runtimeType': instance.$type,
    };

_$HtmlFragmentBlockImpl _$$HtmlFragmentBlockImplFromJson(
  Map<String, dynamic> json,
) => _$HtmlFragmentBlockImpl(
  json['html'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$HtmlFragmentBlockImplToJson(
  _$HtmlFragmentBlockImpl instance,
) => <String, dynamic>{'html': instance.html, 'runtimeType': instance.$type};
