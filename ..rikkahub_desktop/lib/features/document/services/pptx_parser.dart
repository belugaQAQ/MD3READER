import 'dart:io';
import '../../../core/utils/logger.dart';
import '../models/document_model.dart';
import 'document_parser.dart';

class PptxParser implements DocumentParser {
  @override
  List<String> get supportedMimeTypes => [
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',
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
      final textContent = _extractTextFromPptx(bytes);

      return ParsedDocument(
        fileName: file.uri.pathSegments.last,
        mimeType: supportedMimeTypes.first,
        textContent: textContent,
        pageCount: 1,
        wordCount: _countWords(textContent),
        parsedAt: DateTime.now(),
      );
    } catch (e) {
      Logger.error('PPTX parsing error', error: e);
      rethrow;
    }
  }

  String _extractTextFromPptx(List<int> bytes) {
    final buffer = StringBuffer();
    var inTag = false;
    var inText = false;
    var currentText = '';
    var slideCount = 0;

    for (final byte in bytes) {
      final char = String.fromCharCode(byte);
      if (char == '<') { inTag = true; if (inText && currentText.isNotEmpty) { buffer.write(currentText); currentText = ''; } inText = false; continue; }
      if (char == '>') { inTag = false; continue; }
      if (inTag) continue;
      currentText += char;
      inText = true;
    }
    if (currentText.isNotEmpty) buffer.write(currentText);

    final result = buffer.toString();
    final slides = result.split(RegExp(r'ppt/slides/slide[0-9]+'));
    slideCount = slides.length > 1 ? slides.length - 1 : 1;
    final cleanResult = result.replaceAll(RegExp(r'<[^>]+>'), '');

    return '[Slide content extracted] ${cleanResult.replaceAll(RegExp(r'\s+'), ' ').trim()}';
  }

  int _countWords(String text) {
    if (text.trim().isEmpty) return 0;
    return text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }
}
