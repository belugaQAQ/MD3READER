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

    // Extract chapters
    final chapters = <Chapter>[];
    final tocItems = <TocItem>[];

    if (epubBook.Chapters != null) {
      _flattenChapters(epubBook.Chapters!, chapters, tocItems);
    }

    // If no chapters found, try to extract from HTML content
    if (chapters.isEmpty && epubBook.Content?.Html != null) {
      int index = 0;
      for (final entry in epubBook.Content!.Html!.entries) {
        final htmlContent = entry.value.Content ?? '';
        if (htmlContent.trim().isNotEmpty) {
          chapters.add(Chapter(
            title: _extractTitleFromHtml(htmlContent) ?? '第${index + 1}章',
            index: index,
            contentBlocks: [ContentBlock.htmlFragment(htmlContent)],
          ));
          tocItems.add(TocItem(
            title: chapters.last.title,
            chapterIndex: index,
          ));
          index++;
        }
      }
    }

    // Save cover image if available
    String? coverPath;
    if (epubBook.CoverImage != null) {
      // Cover image will be saved by the import service
      // For now, we just note that a cover exists
      coverPath = null; // Will be set by import service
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
          contentBlocks: [ContentBlock.htmlFragment(htmlContent)],
        ));

        final tocItem = TocItem(
          title: chapterTitle,
          chapterIndex: index,
          children: [],
        );

        // Handle sub-chapters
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
        // If the chapter itself has no content but has sub-chapters,
        // just flatten the sub-chapters
        _flattenChapters(epubChapter.SubChapters!, chapters, tocItems);
      }
    }
  }

  String? _extractTitleFromHtml(String html) {
    // Try to find <title>, <h1>, <h2> tags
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
