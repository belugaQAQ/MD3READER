// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParsedDocumentImpl _$$ParsedDocumentImplFromJson(Map<String, dynamic> json) =>
    _$ParsedDocumentImpl(
      fileName: json['fileName'] as String,
      mimeType: json['mimeType'] as String,
      textContent: json['textContent'] as String,
      pageCount: (json['pageCount'] as num?)?.toInt(),
      wordCount: (json['wordCount'] as num?)?.toInt(),
      parsedAt: json['parsedAt'] == null
          ? null
          : DateTime.parse(json['parsedAt'] as String),
    );

Map<String, dynamic> _$$ParsedDocumentImplToJson(
  _$ParsedDocumentImpl instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'mimeType': instance.mimeType,
  'textContent': instance.textContent,
  'pageCount': instance.pageCount,
  'wordCount': instance.wordCount,
  'parsedAt': instance.parsedAt?.toIso8601String(),
};

_$DocumentParseErrorImpl _$$DocumentParseErrorImplFromJson(
  Map<String, dynamic> json,
) => _$DocumentParseErrorImpl(
  fileName: json['fileName'] as String,
  message: json['message'] as String,
  details: json['details'] as String?,
);

Map<String, dynamic> _$$DocumentParseErrorImplToJson(
  _$DocumentParseErrorImpl instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'message': instance.message,
  'details': instance.details,
};
