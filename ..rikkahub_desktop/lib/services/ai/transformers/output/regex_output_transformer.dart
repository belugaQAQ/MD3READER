import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class RegexRule {
  final String id;
  final String name;
  final String pattern;
  final String replacement;
  final bool globalReplace;
  final bool caseSensitive;
  final bool enabled;

  const RegexRule({
    required this.id,
    required this.name,
    required this.pattern,
    required this.replacement,
    this.globalReplace = true,
    this.caseSensitive = false,
    this.enabled = true,
  });
}

class RegexOutputTransformer implements OutputMessageTransformer {
  final List<RegexRule> rules;
  final bool enabled;

  RegexOutputTransformer({
    this.rules = const [],
    this.enabled = true,
  });

  @override
  String get name => 'RegexOutput';

  @override
  int get priority => 90;

  @override
  bool get isEnabled => enabled;

  @override
  Future<models.UIMessage?> visualTransform(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _applyRules(message);
  }

  @override
  Future<models.UIMessage> onGenerationFinish(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _applyRules(message);
  }

  models.UIMessage _applyRules(models.UIMessage message) {
    final activeRules = rules.where((r) => r.enabled).toList();

    if (activeRules.isEmpty) return message;

    final newParts = message.parts.map((part) {
      if (part is models.TextPart) {
        var content = part.content;

        for (final rule in activeRules) {
          content = _applySingleRule(content, rule);
        }

        return models.UIMessagePart.text(content: content);
      }
      return part;
    }).toList();

    return message.copyWith(parts: newParts);
  }

  String _applySingleRule(String text, RegexRule rule) {
    try {
      final regex = RegExp(
        rule.pattern,
        caseSensitive: rule.caseSensitive,
        multiLine: true,
      );

      if (rule.globalReplace) {
        return text.replaceAll(regex, rule.replacement);
      } else {
        return text.replaceFirst(regex, rule.replacement);
      }
    } catch (e) {
      return text;
    }
  }
}
