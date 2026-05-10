import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_model.freezed.dart';
part 'document_model.g.dart';

@freezed
class ParsedDocument with _$ParsedDocument {
  const factory ParsedDocument({
    required String fileName,
    required String mimeType,
    required String textContent,
    int? pageCount,
    int? wordCount,
    DateTime? parsedAt,
  }) = _ParsedDocument;

  factory ParsedDocument.fromJson(Map<String, dynamic> json) =>
      _$ParsedDocumentFromJson(json);
}

@freezed
class DocumentParseError with _$DocumentParseError {
  const factory DocumentParseError({
    required String fileName,
    required String message,
    String? details,
  }) = _DocumentParseError;

  factory DocumentParseError.fromJson(Map<String, dynamic> json) =>
      _$DocumentParseErrorFromJson(json);
}
