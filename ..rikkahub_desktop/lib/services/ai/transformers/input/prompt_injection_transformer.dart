import '../../models/ai_models.dart' as models;
import '../transformer.dart';

enum InjectionPosition { beforeSystem, afterSystem, topOfChat, bottomOfChat, atDepth }

class InjectionRule {
  final String id;
  final String name;
  final String content;
  final InjectionPosition position;
  final int? depth;
  final String? triggerRegex;
  final bool enabled;

  const InjectionRule({
    required this.id,
    required this.name,
    required this.content,
    required this.position,
    this.depth,
    this.triggerRegex,
    this.enabled = true,
  });
}

class PromptInjectionTransformer implements InputMessageTransformer {
  final List<InjectionRule> rules;
  final bool enabled;

  PromptInjectionTransformer({
    this.rules = const [],
    this.enabled = true,
  });

  @override
  String get name => 'PromptInjection';

  @override
  int get priority => 50;

  @override
  bool get isEnabled => enabled;

  @override
  Future<List<models.UIMessage>> transform(
    List<models.UIMessage> messages,
    TransformerContext context,
  ) async {
    var result = messages;

    for (final rule in rules.where((r) => r.enabled)) {
      result = _applyRule(result, rule, context);
    }

    return result;
  }

  List<models.UIMessage> _applyRule(
    List<models.UIMessage> messages,
    InjectionRule rule,
    TransformerContext context,
  ) {
    if (rule.triggerRegex != null) {
      final lastUserMsg = messages.lastWhere(
        (m) => m.role == models.MessageRole.user,
        orElse: () => messages.first,
      );

      final hasText = lastUserMsg.parts.any(
        (p) =>
            p is models.TextPart &&
            RegExp(rule.triggerRegex!).hasMatch(p.content),
      );

      if (!hasText) return messages;
    }

    switch (rule.position) {
      case InjectionPosition.beforeSystem:
        return _injectBeforeSystem(messages, rule);
      case InjectionPosition.afterSystem:
        return _injectAfterSystem(messages, rule);
      case InjectionPosition.topOfChat:
        return _injectTopOfChat(messages, rule);
      case InjectionPosition.bottomOfChat:
        return _injectBottomOfChat(messages, rule);
      case InjectionPosition.atDepth:
        return _injectAtDepth(messages, rule);
    }
  }

  List<models.UIMessage> _injectBeforeSystem(
    List<models.UIMessage> messages,
    InjectionRule rule,
  ) {
    final injection = models.UIMessage.systemText(
      'inj_before_${rule.id}',
      rule.content,
    );
    return [injection, ...messages];
  }

  List<models.UIMessage> _injectAfterSystem(
    List<models.UIMessage> messages,
    InjectionRule rule,
  ) {
    final injection = models.UIMessage.systemText(
      'inj_after_${rule.id}',
      rule.content,
    );

    final lastSystemIdx = messages.lastIndexWhere(
      (m) => m.role == models.MessageRole.system,
    );

    if (lastSystemIdx == -1) return [injection, ...messages];

    return [
      ...messages.sublist(0, lastSystemIdx + 1),
      injection,
      ...messages.sublist(lastSystemIdx + 1),
    ];
  }

  List<models.UIMessage> _injectTopOfChat(
    List<models.UIMessage> messages,
    InjectionRule rule,
  ) {
    final firstNonSystemIdx = messages.indexWhere(
      (m) => m.role != models.MessageRole.system,
    );

    if (firstNonSystemIdx == -1) return messages;

    final injection = models.UIMessage.systemText(
      'inj_top_${rule.id}',
      rule.content,
    );

    return [
      ...messages.sublist(0, firstNonSystemIdx),
      injection,
      ...messages.sublist(firstNonSystemIdx),
    ];
  }

  List<models.UIMessage> _injectBottomOfChat(
    List<models.UIMessage> messages,
    InjectionRule rule,
  ) {
    final injection = models.UIMessage.systemText(
      'inj_bottom_${rule.id}',
      rule.content,
    );
    return [...messages, injection];
  }

  List<models.UIMessage> _injectAtDepth(
    List<models.UIMessage> messages,
    InjectionRule rule,
  ) {
    final depth = rule.depth ?? 0;
    if (depth < 0 || depth >= messages.length) return messages;

    final injection = models.UIMessage.systemText(
      'inj_depth_${rule.id}',
      rule.content,
    );

    return [
      ...messages.sublist(0, depth),
      injection,
      ...messages.sublist(depth),
    ];
  }
}
