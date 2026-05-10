import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class ThinkTagTransformer implements OutputMessageTransformer {
  final bool enabled;

  ThinkTagTransformer({this.enabled = true});

  @override
  String get name => 'ThinkTagTransformer';

  @override
  int get priority => 10;

  @override
  bool get isEnabled => enabled;

  @override
  Future<models.UIMessage?> visualTransform(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _extractThinkTags(message);
  }

  @override
  Future<models.UIMessage> onGenerationFinish(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _extractThinkTags(message);
  }

  models.UIMessage _extractThinkTags(models.UIMessage message) {
    final newParts = <models.UIMessagePart>[];
    var hasReasoning = false;

    for (final part in message.parts) {
      if (part is models.TextPart) {
        final text = part.content;
        final result = _processText(text);
        if (result != null) {
          hasReasoning = true;
          newParts.addAll(result);
        } else {
          newParts.add(part);
        }
      } else {
        newParts.add(part);
      }
    }

    if (!hasReasoning) return message;

    return message.copyWith(parts: newParts);
  }

  List<models.UIMessagePart>? _processText(String text) {
    const openTag = '<think';
    const closeTag = '/think>';
    
    final openIndex = text.indexOf(openTag);
    final closeIndex = text.indexOf(closeTag);

    if (openIndex == -1 || closeIndex == -1 || closeIndex <= openIndex) {
      return null;
    }

    final parts = <models.UIMessagePart>[];

    final tagEndIndex = text.indexOf('>', openIndex);
    if (tagEndIndex == -1 || tagEndIndex >= closeIndex) return null;

    final beforeText = text.substring(0, openIndex).trim();
    if (beforeText.isNotEmpty) {
      parts.add(models.UIMessagePart.text(content: beforeText));
    }

    final reasoningText = text.substring(tagEndIndex + 1, closeIndex).trim();
    if (reasoningText.isNotEmpty) {
      parts.add(models.UIMessagePart.reasoning(text: reasoningText));
    }

    final remainingText = text.substring(closeIndex + closeTag.length).trim();
    if (remainingText.isNotEmpty) {
      final nestedResult = _processText(remainingText);
      if (nestedResult != null) {
        parts.addAll(nestedResult);
      } else {
        parts.add(models.UIMessagePart.text(content: remainingText));
      }
    }

    return parts.isEmpty ? null : parts;
  }
}
