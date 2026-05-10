import 'models/book_content.dart';
import 'epub_parser.dart';
import 'txt_parser.dart';
import 'mobi_parser.dart';

class BookParserFactory {
  static final _epubParser = EpubParser();
  static final _txtParser = TxtParser();
  static final _mobiParser = MobiParser();

  static Future<BookContent> parse(String filePath) async {
    final ext = filePath.split('.').last.toLowerCase();
    switch (ext) {
      case 'epub':
        return _epubParser.parse(filePath);
      case 'txt':
        return _txtParser.parse(filePath);
      case 'mobi':
      case 'azw3':
        return _mobiParser.parse(filePath);
      default:
        throw UnsupportedError('不支持的格式: $ext');
    }
  }

  static bool isSupported(String filePath) {
    final ext = filePath.split('.').last.toLowerCase();
    return ['epub', 'txt', 'mobi', 'azw3'].contains(ext);
  }
}
