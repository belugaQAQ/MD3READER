import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'models/content_block.dart';
import 'models/chapter.dart';
import 'text_style_resolver.dart';

/// 内容渲染器，将 Chapter 的 ContentBlock 列表转换为 Flutter Widget
class ContentRenderer {
  final TextStyleResolver styleResolver;

  ContentRenderer({required this.styleResolver});

  /// 渲染整个章节为 Widget 列表
  List<Widget> renderChapter(Chapter chapter) {
    final widgets = <Widget>[];

    // 章节标题
    widgets.add(
      Padding(
        padding: EdgeInsets.only(
          bottom: styleResolver.paragraphSpacing * 2,
        ),
        child: Text(
          chapter.title,
          style: styleResolver.titleStyle,
        ),
      ),
    );

    // 渲染内容块
    for (final block in chapter.contentBlocks) {
      widgets.addAll(_renderBlock(block));
    }

    return widgets;
  }

  /// 渲染单个内容块
  List<Widget> _renderBlock(ContentBlock block) {
    return block.when(
      text: (content) => _renderTextBlock(content),
      image: (path, alt) => _renderImageBlock(path, alt),
      htmlFragment: (html) => _renderHtmlBlock(html),
    );
  }

  /// 渲染纯文本块
  List<Widget> _renderTextBlock(String content) {
    final paragraphs = content.split(RegExp(r'\n\s*\n'));
    return paragraphs
        .where((p) => p.trim().isNotEmpty)
        .map((paragraph) {
      final lines = paragraph.trim().split(RegExp(r'\r?\n'));
      final text = lines.join('\n');
      return Padding(
        padding: EdgeInsets.only(
          bottom: styleResolver.paragraphSpacing,
        ),
        child: Text(
          text,
          style: styleResolver.bodyStyle,
          textAlign: TextAlign.justify,
        ),
      );
    }).toList();
  }

  /// 渲染图片块
  List<Widget> _renderImageBlock(String path, String? alt) {
    return [
      Padding(
        padding: EdgeInsets.only(
          bottom: styleResolver.paragraphSpacing,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: Image.asset(
              path,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.broken_image_outlined,
                        size: 48,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        alt ?? '图片加载失败',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    ];
  }

  /// 渲染 HTML 片段块
  List<Widget> _renderHtmlBlock(String html) {
    return [
      Padding(
        padding: EdgeInsets.only(
          bottom: styleResolver.paragraphSpacing,
        ),
        child: HtmlWidget(
          html,
          textStyle: styleResolver.bodyStyle,
        ),
      ),
    ];
  }
}
