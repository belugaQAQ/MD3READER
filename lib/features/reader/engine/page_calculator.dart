import 'package:flutter/material.dart';
import 'models/content_block.dart';
import 'models/chapter.dart';
import 'text_style_resolver.dart';

/// 单页内容
class PageContent {
  /// 该页包含的内容块（带索引和偏移）
  final int chapterIndex;
  final List<ContentBlock> blocks;
  final int pageIndexInChapter;
  final int totalPagesInChapter;

  const PageContent({
    required this.chapterIndex,
    required this.blocks,
    required this.pageIndexInChapter,
    required this.totalPagesInChapter,
  });
}

/// 分页结果
class PaginationResult {
  final List<PageContent> pages;
  final int totalChapters;
  final int totalPages;

  const PaginationResult({
    required this.pages,
    required this.totalChapters,
    required this.totalPages,
  });
}

/// 页面计算器，使用 TextPainter 估算文本高度并分页
class PageCalculator {
  final TextStyleResolver styleResolver;
  final Size screenSize;
  final EdgeInsets contentPadding;

  PageCalculator({
    required this.styleResolver,
    required this.screenSize,
    EdgeInsets? contentPadding,
  }) : contentPadding = contentPadding ?? styleResolver.contentPadding;

  /// 可用内容区域大小
  Size get availableSize => Size(
        screenSize.width - contentPadding.horizontal,
        screenSize.height - contentPadding.vertical,
      );

  /// 对章节列表进行分页
  PaginationResult paginate(List<Chapter> chapters) {
    final pages = <PageContent>[];

    for (final chapter in chapters) {
      final chapterPages = _paginateChapter(chapter);
      pages.addAll(chapterPages);
    }

    return PaginationResult(
      pages: pages,
      totalChapters: chapters.length,
      totalPages: pages.length,
    );
  }

  /// 对单个章节进行分页
  List<PageContent> _paginateChapter(Chapter chapter) {
    final available = availableSize;
    double currentHeight = 0;
    final currentPageBlocks = <ContentBlock>[];
    final pages = <PageContent>[];

    for (int i = 0; i < chapter.contentBlocks.length; i++) {
      final block = chapter.contentBlocks[i];
      final blockHeight = _measureBlockHeight(block, available.width);

      if (currentHeight + blockHeight > available.height &&
          currentPageBlocks.isNotEmpty) {
        // 当前页已满，保存当前页
        pages.add(PageContent(
          chapterIndex: chapter.index,
          blocks: List.from(currentPageBlocks),
          pageIndexInChapter: pages.length,
          totalPagesInChapter: 0, // 稍后更新
        ));
        currentPageBlocks.clear();
        currentHeight = 0;
      }

      // 如果单个块超过一页高度，需要拆分文本块
      if (blockHeight > available.height && block is TextBlock) {
        final subPages = _splitTextBlock(
          block,
          available.width,
          available.height,
          chapter.index,
          pages.length,
        );
        pages.addAll(subPages);
        currentHeight = 0;
        currentPageBlocks.clear();
      } else {
        currentPageBlocks.add(block);
        currentHeight += blockHeight;
      }
    }

    // 最后一页
    if (currentPageBlocks.isNotEmpty) {
      pages.add(PageContent(
        chapterIndex: chapter.index,
        blocks: List.from(currentPageBlocks),
        pageIndexInChapter: pages.length,
        totalPagesInChapter: 0,
      ));
    }

    // 空章节至少一页
    if (pages.isEmpty) {
      pages.add(PageContent(
        chapterIndex: chapter.index,
        blocks: const [ContentBlock.text('')],
        pageIndexInChapter: 0,
        totalPagesInChapter: 1,
      ));
    }

    // 更新总页数
    final totalInChapter = pages.length;
    for (int i = 0; i < pages.length; i++) {
      pages[i] = PageContent(
        chapterIndex: pages[i].chapterIndex,
        blocks: pages[i].blocks,
        pageIndexInChapter: i,
        totalPagesInChapter: totalInChapter,
      );
    }

    return pages;
  }

  /// 测量内容块的高度
  double _measureBlockHeight(ContentBlock block, double maxWidth) {
    return block.when(
      text: (content) => _measureTextHeight(content, maxWidth),
      image: (path, alt) => _measureImageHeight(),
      htmlFragment: (html) => _measureHtmlHeight(html, maxWidth),
    );
  }

  /// 使用 TextPainter 测量文本高度
  double _measureTextHeight(String content, double maxWidth) {
    final paragraphs = content.split(RegExp(r'\n\s*\n'));
    double totalHeight = 0;

    for (final paragraph in paragraphs) {
      if (paragraph.trim().isEmpty) continue;
      final painter = TextPainter(
        text: TextSpan(text: paragraph.trim(), style: styleResolver.bodyStyle),
        textDirection: TextDirection.ltr,
        maxLines: null,
      );
      painter.layout(maxWidth: maxWidth);
      totalHeight += painter.height + styleResolver.paragraphSpacing;
    }

    return totalHeight;
  }

  /// 估算图片高度（固定高度）
  double _measureImageHeight() {
    return 200.0 + styleResolver.paragraphSpacing;
  }

  /// 估算 HTML 片段高度（粗略估算）
  double _measureHtmlHeight(String html, double maxWidth) {
    // 简单估算：去掉标签后的纯文本长度 * 字体高度 / 每行字数
    final plainText = html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
    if (plainText.isEmpty) return 0;

    final charWidth = styleResolver.config.fontSize * 0.6;
    final lineHeight = styleResolver.config.fontSize * styleResolver.config.lineHeight;
    final charsPerLine = (maxWidth / charWidth).floor();
    if (charsPerLine <= 0) return lineHeight;

    final lineCount = (plainText.length / charsPerLine).ceil();
    return lineCount * lineHeight + styleResolver.paragraphSpacing;
  }

  /// 拆分过长的文本块为多页
  List<PageContent> _splitTextBlock(
    TextBlock block,
    double maxWidth,
    double maxHeight,
    int chapterIndex,
    int startPageIndex,
  ) {
    final text = block.content;
    final paragraphs = text.split(RegExp(r'\n\s*\n'));
    final pages = <PageContent>[];
    double currentHeight = 0;
    final currentParagraphs = <String>[];

    for (final paragraph in paragraphs) {
      if (paragraph.trim().isEmpty) continue;

      final painter = TextPainter(
        text: TextSpan(text: paragraph.trim(), style: styleResolver.bodyStyle),
        textDirection: TextDirection.ltr,
        maxLines: null,
      );
      painter.layout(maxWidth: maxWidth);
      final paragraphHeight = painter.height + styleResolver.paragraphSpacing;

      if (currentHeight + paragraphHeight > maxHeight && currentParagraphs.isNotEmpty) {
        pages.add(PageContent(
          chapterIndex: chapterIndex,
          blocks: [ContentBlock.text(currentParagraphs.join('\n\n'))],
          pageIndexInChapter: startPageIndex + pages.length,
          totalPagesInChapter: 0,
        ));
        currentParagraphs.clear();
        currentHeight = 0;
      }

      currentParagraphs.add(paragraph.trim());
      currentHeight += paragraphHeight;
    }

    if (currentParagraphs.isNotEmpty) {
      pages.add(PageContent(
        chapterIndex: chapterIndex,
        blocks: [ContentBlock.text(currentParagraphs.join('\n\n'))],
        pageIndexInChapter: startPageIndex + pages.length,
        totalPagesInChapter: 0,
      ));
    }

    return pages;
  }
}
