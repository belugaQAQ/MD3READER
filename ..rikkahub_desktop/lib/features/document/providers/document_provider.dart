import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/error_handler.dart';
import '../models/document_model.dart';
import '../services/document_parser.dart';
import '../services/docx_parser.dart';
import '../services/pdf_parser.dart';
import '../services/pptx_parser.dart';

final documentServiceProvider = Provider<DocumentService>((ref) {
  return DocumentService();
});

class DocumentService {
  late final List<DocumentParser?> _parsers;

  DocumentService() {
    _parsers = [
      PdfParser(),
      DocxParser(),
      PptxParser(),
    ];
  }

  List<String> get supportedMimeTypes {
    return _parsers
        .whereType<DocumentParser>()
        .expand((p) => p.supportedMimeTypes)
        .toList();
  }

  Future<ParsedDocument> parseDocument(String filePath, String mimeType) async {
    final parser = _parsers.whereType<DocumentParser>().where((p) => p.supportsFile(mimeType)).firstOrNull;

    if (parser == null) {
      throw AppException(
        message: 'Unsupported document type: $mimeType',
        type: AppErrorType.file,
      );
    }

    return parser.parse(filePath);
  }

  Stream<ParsedDocument> parseDocuments(List<DocumentInput> inputs) async* {
    for (final input in inputs) {
      try {
        final result = await parseDocument(input.filePath, input.mimeType);
        yield result;
      } catch (e) {
        ErrorHandler.handleError(e, null);
      }
    }
  }
}

class DocumentInput {
  final String filePath;
  final String mimeType;

  const DocumentInput({required this.filePath, required this.mimeType});
}
