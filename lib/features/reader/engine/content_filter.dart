import 'models/content_block.dart';
import 'models/chapter.dart';

/// 内容过滤器，应用替换规则到章节内容
class ContentFilter {
  final List<ReplaceRuleData> rules;

  ContentFilter({this.rules = const []});

  /// 对章节内容应用所有启用的替换规则
  Chapter apply(Chapter chapter) {
    final filteredBlocks = chapter.contentBlocks.map((block) {
      return _applyToBlock(block, chapter.title);
    }).toList();

    return Chapter(
      title: chapter.title,
      index: chapter.index,
      contentBlocks: filteredBlocks,
    );
  }

  ContentBlock _applyToBlock(ContentBlock block, String chapterTitle) {
    return block.when(
      text: (content) => ContentBlock.text(_applyRules(content, chapterTitle)),
      image: (path, alt) => ContentBlock.image(path, alt),
      htmlFragment: (html) =>
          ContentBlock.htmlFragment(_applyRules(html, chapterTitle)),
    );
  }

  /// 对文本内容应用所有匹配的替换规则
  String _applyRules(String content, String chapterTitle) {
    var result = content;
    for (final rule in rules) {
      if (!rule.isEnabled) continue;
      if (!_matchesScope(rule.scope, chapterTitle)) continue;
      try {
        final regex = RegExp(rule.pattern);
        result = result.replaceAll(regex, rule.replacement);
      } catch (_) {
        // 正则表达式无效，跳过此规则
        continue;
      }
    }
    return result;
  }

  /// 检查规则的作用域是否匹配当前章节
  /// scope 为 null 或空表示应用于所有章节
  /// scope 可以是逗号分隔的章节标题模式
  bool _matchesScope(String? scope, String chapterTitle) {
    if (scope == null || scope.trim().isEmpty) return true;
    final patterns = scope.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty);
    for (final pattern in patterns) {
      try {
        if (RegExp(pattern).hasMatch(chapterTitle)) return true;
      } catch (_) {
        if (chapterTitle.contains(pattern)) return true;
      }
    }
    return false;
  }
}

/// 替换规则数据类，与数据库模型解耦
class ReplaceRuleData {
  final String name;
  final String pattern;
  final String replacement;
  final bool isEnabled;
  final String? scope;

  const ReplaceRuleData({
    required this.name,
    required this.pattern,
    required this.replacement,
    this.isEnabled = true,
    this.scope,
  });
}
