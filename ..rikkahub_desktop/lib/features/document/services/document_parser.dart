import '../models/document_model.dart';

abstract class DocumentParser {
  List<String> get supportedMimeTypes;
  bool supportsFile(String mimeType);
  Future<ParsedDocument> parse(String filePath);
}
