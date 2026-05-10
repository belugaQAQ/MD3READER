import 'chapter.dart';

class TocItem {
  final String title;
  final int chapterIndex;
  final List<TocItem> children;

  TocItem({
    required this.title,
    required this.chapterIndex,
    this.children = const [],
  });
}

class BookContent {
  final String title;
  final String author;
  final String? coverPath;
  final List<Chapter> chapters;
  final List<TocItem> toc;

  BookContent({
    required this.title,
    required this.author,
    this.coverPath,
    required this.chapters,
    required this.toc,
  });
}
