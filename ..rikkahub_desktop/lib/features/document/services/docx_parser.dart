import 'dart:io';
import '../../../core/utils/logger.dart';
import '../models/document_model.dart';
import 'document_parser.dart';

class DocxParser implements DocumentParser {
  @override
  List<String> get supportedMimeTypes => [
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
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
      final textContent = _extractTextFromDocx(bytes);

      return ParsedDocument(
        fileName: file.uri.pathSegments.last,
        mimeType: supportedMimeTypes.first,
        textContent: textContent,
        wordCount: _countWords(textContent),
        parsedAt: DateTime.now(),
      );
    } catch (e) {
      Logger.error('DOCX parsing error', error: e);
      rethrow;
    }
  }

  String _extractTextFromDocx(List<int> bytes) {
    final buffer = StringBuffer();
    var inTag = false;
    var inText = false;
    var currentText = '';

    for (final byte in bytes) {
      final char = String.fromCharCode(byte);
      if (char == '<') { inTag = true; if (inText && currentText.isNotEmpty) { buffer.write(currentText); currentText = ''; } inText = false; continue; }
      if (char == '>') { inTag = false; continue; }
      if (inTag) continue;
      if (char == '&') continue;
      currentText += char;
      inText = true;
    }
    if (currentText.isNotEmpty) buffer.write(currentText);

    final result = buffer.toString();
    final cleanResult = result.replaceAll(RegExp(r'<[^>]+>'), '');
    return cleanResult.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  int _countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }
}
