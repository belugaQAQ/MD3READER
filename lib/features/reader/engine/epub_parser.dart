import 'dart:io';
import 'package:epubx/epubx.dart';
import 'models/content_block.dart';
import 'models/chapter.dart';
import 'models/book_content.dart';

class EpubParser {
  Future<BookContent> parse(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final epubBook = await EpubReader.readBook(bytes);

    final title = epubBook.Title ?? '未知书名';
    final author = epubBook.Author ?? '未知作者';

    final chapters = <Chapter>[];
    final tocItems = <TocItem>[];

    if (epubBook.Chapters != null) {
      _flattenChapters(epubBook.Chapters!, chapters, tocItems);
    }

    if (chapters.isEmpty && epubBook.Content?.Html != null) {
      int index = 0;
      for (final entry in epubBook.Content!.Html!.entries) {
        final htmlContent = entry.value.Content ?? '';
        if (htmlContent.trim().isNotEmpty) {
          chapters.add(Chapter(
            title: _extractTitleFromHtml(htmlContent) ?? '第${index + 1}章',
            index: index,
            contentBlocks: _parseHtmlToBlocks(htmlContent),
          ));
          tocItems.add(TocItem(
            title: chapters.last.title,
            chapterIndex: index,
          ));
          index++;
        }
      }
    }

    String? coverPath;
    if (epubBook.CoverImage != null) {
      coverPath = null;
    }

    return BookContent(
      title: title,
      author: author,
      coverPath: coverPath,
      chapters: chapters,
      toc: tocItems,
    );
  }

  void _flattenChapters(
    List<EpubChapter> epubChapters,
    List<Chapter> chapters,
    List<TocItem> tocItems,
  ) {
    for (final epubChapter in epubChapters) {
      final index = chapters.length;
      final chapterTitle = epubChapter.Title ?? '第${index + 1}章';
      final htmlContent = epubChapter.HtmlContent ?? '';

      if (htmlContent.trim().isNotEmpty) {
        chapters.add(Chapter(
          title: chapterTitle,
          index: index,
          contentBlocks: _parseHtmlToBlocks(htmlContent),
        ));

        final tocItem = TocItem(
          title: chapterTitle,
          chapterIndex: index,
          children: [],
        );

        if (epubChapter.SubChapters != null &&
            epubChapter.SubChapters!.isNotEmpty) {
          _flattenChapters(
            epubChapter.SubChapters!,
            chapters,
            tocItem.children,
          );
        }

        tocItems.add(tocItem);
      } else if (epubChapter.SubChapters != null &&
          epubChapter.SubChapters!.isNotEmpty) {
        _flattenChapters(epubChapter.SubChapters!, chapters, tocItems);
      }
    }
  }

  List<ContentBlock> _parseHtmlToBlocks(String rawHtml) {
    final bodyContent = _extractBodyContent(rawHtml);
    final cleaned = _cleanHtml(bodyContent);

    if (cleaned.trim().isEmpty) return [];

    return [ContentBlock.htmlFragment(cleaned)];
  }

  String _extractBodyContent(String html) {
    final bodyMatch = RegExp(
      r'<body[^>]*>([\s\S]*?)</body>',
      caseSensitive: false,
    ).firstMatch(html);

    if (bodyMatch != null) {
      return bodyMatch.group(1) ?? '';
    }

    final htmlTagMatch = RegExp(
      r'<html[^>]*>([\s\S]*?)</html>',
      caseSensitive: false,
    ).firstMatch(html);

    if (htmlTagMatch != null) {
      final inner = htmlTagMatch.group(1) ?? '';
      final innerBody = RegExp(
        r'<body[^>]*>([\s\S]*?)</body>',
        caseSensitive: false,
      ).firstMatch(inner);
      if (innerBody != null) return innerBody.group(1) ?? '';
    }

    return html;
  }

  String _cleanHtml(String html) {
    var cleaned = html;

    cleaned = cleaned.replaceAll(
      RegExp(r'<script[\s\S]*?</script>', caseSensitive: false),
      '',
    );

    cleaned = cleaned.replaceAll(
      RegExp(r'<style[\s\S]*?</style>', caseSensitive: false),
      '',
    );

    cleaned = cleaned.replaceAll(
      RegExp(r'<link[^>]*>', caseSensitive: false),
      '',
    );

    cleaned = cleaned.replaceAll(
      RegExp(r'<meta[^>]*>', caseSensitive: false),
      '',
    );

    cleaned = cleaned.replaceAllMapped(
      RegExp(r'<img[^>]+src\s*=\s*["\']([^"\']*)["\'][^>]*>', caseSensitive: false),
      (match) {
        final src = match.group(1) ?? '';
        if (src.startsWith('data:') || src.startsWith('http')) {
          return match.group(0) ?? '';
        }
        return '';
      },
    );

    return cleaned.trim();
  }

  String? _extractTitleFromHtml(String html) {
    final h1Match = RegExp(r'<h1[^>]*>(.*?)</h1>', caseSensitive: false)
        .firstMatch(html);
    if (h1Match != null) {
      return _stripHtmlTags(h1Match.group(1) ?? '');
    }

    final h2Match = RegExp(r'<h2[^>]*>(.*?)</h2>', caseSensitive: false)
        .firstMatch(html);
    if (h2Match != null) {
      return _stripHtmlTags(h2Match.group(1) ?? '');
    }

    final titleMatch = RegExp(r'<title[^>]*>(.*?)</title>', caseSensitive: false)
        .firstMatch(html);
    if (titleMatch != null) {
      return _stripHtmlTags(titleMatch.group(1) ?? '');
    }

    return null;
  }

  String _stripHtmlTags(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }
}
