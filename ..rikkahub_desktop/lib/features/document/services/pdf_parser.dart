import 'dart:io';
import '../../../core/utils/logger.dart';
import '../models/document_model.dart';
import 'document_parser.dart';

class PdfParser implements DocumentParser {
  @override
  List<String> get supportedMimeTypes => [
        'application/pdf',
      ];

  @override
  bool supportsFile(String mimeType) => supportedMimeTypes.contains(mimeType);

  @override
  Future<ParsedDocument> parse(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('File not found: $filePath');
    }

    try {
      final bytes = await file.readAsBytes();
      final textContent = _extractTextFromPdf(bytes);

      return ParsedDocument(
        fileName: file.uri.pathSegments.last,
        mimeType: 'application/pdf',
        textContent: textContent,
        pageCount: 1,
        wordCount: _countWords(textContent),
        parsedAt: DateTime.now(),
      );
    } catch (e) {
      Logger.error('PDF parsing error', error: e);
      rethrow;
    }
  }

  String _extractTextFromPdf(List<int> bytes) {
    final buffer = StringBuffer();
    var i = 0;

    while (i < bytes.length - 4) {
      if (bytes[i] == 0x28 && bytes[i + 1] == 0x29 && bytes[i + 2] == 0x54) {
        i += 3;
        final length = (bytes[i] << 24) | (bytes[i + 1] << 16) | (bytes[i + 2] << 8) | bytes[i + 3];
        i += 4;
        for (var j = 0; j < length && i + j < bytes.length; j++) {
          final char = bytes[i + j];
          if (char > 31 && char < 127) {
            buffer.writeCharCode(char);
          } else if (char == 10 || char == 13) {
            buffer.write(' ');
          }
        }
        i += length;
      } else {
        i++;
      }
    }

    return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  int _countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }
}
