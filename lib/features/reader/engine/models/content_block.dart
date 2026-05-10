import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_block.freezed.dart';
part 'content_block.g.dart';

@freezed
class ContentBlock with _$ContentBlock {
  const factory ContentBlock.text(String content) = TextBlock;
  const factory ContentBlock.image(String path, String? alt) = ImageBlock;
  const factory ContentBlock.htmlFragment(String html) = HtmlFragmentBlock;
  factory ContentBlock.fromJson(Map<String, dynamic> json) =>
      _$ContentBlockFromJson(json);
}
