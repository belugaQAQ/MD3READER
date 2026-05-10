import 'models/content_block.dart';
import 'models/chapter.dart';
import 'models/book_content.dart';

class MobiParser {
  Future<BookContent> parse(String filePath) async {
    // MOBI/AZW3 format is not yet supported
    // Return a placeholder book content with a "not supported" message
    return BookContent(
      title: 'MOBI格式暂不支持',
      author: '',
      chapters: [
        Chapter(
          title: '提示',
          index: 0,
          contentBlocks: [
            const ContentBlock.text('MOBI/AZW3 格式暂不支持，请使用 EPUB 或 TXT 格式的书籍。'),
          ],
        ),
      ],
      toc: [
        TocItem(title: '提示', chapterIndex: 0),
      ],
    );
  }
}
