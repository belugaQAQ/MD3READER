import 'dart:io';
import 'package:drift/drift.dart';
import 'package:epubx/epubx.dart' show EpubReader;
import 'package:image/image.dart' show encodePng;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart' show getApplicationDocumentsDirectory;
import 'package:uuid/uuid.dart';
import '../../data/datasources/local/database/app_database.dart';
import '../../data/repositories/book_repository.dart';
import '../../core/utils/logger.dart';
import '../../features/reader/engine/book_parser_factory.dart';
import '../../features/reader/engine/models/book_content.dart';

class BookImportService {
  final BookRepository _repository;
  final _uuid = const Uuid();

  BookImportService(this._repository);

  /// Import a single book file
  Future<Book> importBook(String filePath) async {
    if (!BookParserFactory.isSupported(filePath)) {
      throw UnsupportedError('不支持的格式: ${p.extension(filePath)}');
    }

    final file = File(filePath);
    if (!await file.exists()) {
      throw FileSystemException('文件不存在', filePath);
    }

    final fileSize = await file.length();
    final format = p.extension(filePath).toLowerCase().replaceFirst('.', '');

    // Parse the book content
    final bookContent = await BookParserFactory.parse(filePath);

    // Save cover image if available (for EPUB)
    String? coverPath;
    if (format == 'epub') {
      coverPath = await _saveCoverImage(filePath, bookContent);
    }

    // Create database entry
    final companion = BooksTableCompanion.insert(
      title: bookContent.title,
      author: Value(bookContent.author),
      coverPath: Value(coverPath),
      filePath: filePath,
      fileSize: fileSize,
      format: format,
    );

    final id = await _repository.insertBook(companion);
    final book = await _repository.getBookById(id);
    if (book == null) {
      throw StateError('导入后书籍不存在');
    }
    return book;
  }

  /// Import all supported files from a directory recursively
  Future<List<Book>> importDirectory(String dirPath) async {
    final dir = Directory(dirPath);
    if (!await dir.exists()) {
      throw FileSystemException('目录不存在', dirPath);
    }

    final books = <Book>[];
    const supportedExtensions = ['epub', 'txt', 'mobi', 'azw3'];

    await for (final entity in dir.list(recursive: true)) {
      if (entity is File) {
        final ext = p.extension(entity.path).toLowerCase().replaceFirst('.', '');
        if (supportedExtensions.contains(ext)) {
          try {
            final book = await importBook(entity.path);
            books.add(book);
            AppLogger.info('成功导入: ${book.title}');
          } catch (e) {
            AppLogger.warning('导入失败: ${entity.path}, 错误: $e');
          }
        }
      }
    }

    return books;
  }

  /// Save cover image from EPUB to app documents directory
  Future<String?> _saveCoverImage(String filePath, BookContent bookContent) async {
    try {
      final bytes = await File(filePath).readAsBytes();
      final epubBook = await EpubReader.readBook(bytes);

      if (epubBook.CoverImage != null) {
        final coverDir = await _getCoverDir();
        final coverFileName = '${_uuid.v4()}.png';
        final coverFile = File(p.join(coverDir, coverFileName));

        final pngBytes = encodePng(epubBook.CoverImage!);
        await coverFile.writeAsBytes(pngBytes);

        return coverFile.path;
      }
    } catch (e) {
      AppLogger.warning('保存封面失败: $e');
    }
    return null;
  }

  Future<String> _getCoverDir() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final coverDir = p.join(dbFolder.path, 'covers');
    final dir = Directory(coverDir);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return coverDir;
  }
}
