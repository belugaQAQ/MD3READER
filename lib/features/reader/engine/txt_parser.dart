import 'dart:io';
import 'dart:convert';
import 'models/content_block.dart';
import 'models/chapter.dart';
import 'models/book_content.dart';

class TxtParser {
  /// Common chapter title patterns
  static final _chapterPatterns = [
    RegExp(r'^第[零一二三四五六七八九十百千万\d]+[章节回卷集部篇]', multiLine: true),
    RegExp(r'^第\d+[章节回卷集部篇]', multiLine: true),
    RegExp(r'^Chapter\s+\d+', caseSensitive: false, multiLine: true),
    RegExp(r'^卷[零一二三四五六七八九十百千万\d]+', multiLine: true),
    RegExp(r'^Part\s+\d+', caseSensitive: false, multiLine: true),
    RegExp(r'^序[章言篇]?', multiLine: true),
    RegExp(r'^引[子言]?', multiLine: true),
    RegExp(r'^尾声', multiLine: true),
    RegExp(r'^后记', multiLine: true),
  ];

  Future<BookContent> parse(String filePath) async {
    final file = File(filePath);
    final rawBytes = await file.readAsBytes();

    // Detect encoding: try UTF-8 first, fallback to GBK
    String content;
    try {
      content = utf8.decode(rawBytes);
      // Verify it's valid UTF-8 by checking for replacement characters
      if (content.contains('�')) {
        throw const FormatException('Not valid UTF-8');
      }
    } catch (_) {
      // Fallback to GBK (latin1 decode then re-encode)
      content = _decodeGbk(rawBytes);
    }

    final fileName = filePath.split(Platform.pathSeparator).last;
    final titleWithoutExt = fileName.replaceAll(RegExp(r'\.[^.]+$'), '');

    final chapters = _splitChapters(content);
    final tocItems = <TocItem>[];

    for (int i = 0; i < chapters.length; i++) {
      tocItems.add(TocItem(
        title: chapters[i].title,
        chapterIndex: i,
      ));
    }

    return BookContent(
      title: titleWithoutExt,
      author: '未知作者',
      chapters: chapters,
      toc: tocItems,
    );
  }

  String _decodeGbk(List<int> bytes) {
    // Simple GBK fallback: use latin1 as a rough approximation
    // For proper GBK support, a dedicated package like gbk_codec would be needed
    try {
      return latin1.decode(bytes);
    } catch (_) {
      return String.fromCharCodes(bytes);
    }
  }

  List<Chapter> _splitChapters(String content) {
    final lines = content.split(RegExp(r'\r?\n'));
    final chapters = <Chapter>[];
    final currentTitle = StringBuffer();
    final currentContent = StringBuffer();
    int chapterIndex = 0;
    bool foundFirstChapter = false;

    for (final line in lines) {
      final trimmedLine = line.trim();

      if (_isChapterTitle(trimmedLine)) {
        if (foundFirstChapter || currentContent.toString().trim().isNotEmpty) {
          // Save the previous chapter
          final text = currentContent.toString().trim();
          if (text.isNotEmpty) {
            chapters.add(Chapter(
              title: currentTitle.toString().isNotEmpty
                  ? currentTitle.toString()
                  : '前言',
              index: chapterIndex++,
              contentBlocks: [ContentBlock.text(text)],
            ));
          }
        }

        currentTitle.clear();
        currentTitle.write(trimmedLine);
        currentContent.clear();
        foundFirstChapter = true;
      } else {
        if (currentContent.isNotEmpty && trimmedLine.isNotEmpty) {
          currentContent.write('\n');
        }
        currentContent.write(line);
      }
    }

    // Add the last chapter
    final text = currentContent.toString().trim();
    if (text.isNotEmpty) {
      chapters.add(Chapter(
        title: currentTitle.toString().isNotEmpty
            ? currentTitle.toString()
            : (chapters.isEmpty ? '正文' : '第${chapterIndex + 1}章'),
        index: chapterIndex,
        contentBlocks: [ContentBlock.text(text)],
      ));
    }

    // If no chapters were detected, treat the whole content as one chapter
    if (chapters.isEmpty) {
      chapters.add(Chapter(
        title: '正文',
        index: 0,
        contentBlocks: [ContentBlock.text(content.trim())],
      ));
    }

    return chapters;
  }

  bool _isChapterTitle(String line) {
    if (line.isEmpty) return false;

    for (final pattern in _chapterPatterns) {
      if (pattern.hasMatch(line)) {
        return true;
      }
    }

    return false;
  }
}
