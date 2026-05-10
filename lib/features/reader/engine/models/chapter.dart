import 'content_block.dart';

class Chapter {
  final String title;
  final int index;
  final List<ContentBlock> contentBlocks;

  Chapter({
    required this.title,
    required this.index,
    required this.contentBlocks,
  });
}
