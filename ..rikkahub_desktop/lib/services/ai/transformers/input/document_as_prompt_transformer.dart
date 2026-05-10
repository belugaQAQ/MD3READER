import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class DocumentAsPromptTransformer implements InputMessageTransformer {
  final bool enabled;

  DocumentAsPromptTransformer({this.enabled = true});

  @override
  String get name => 'DocumentAsPrompt';

  @override
  int get priority => 30;

  @override
  bool get isEnabled => enabled;

  @override
  Future<List<models.UIMessage>> transform(
    List<models.UIMessage> messages,
    TransformerContext context,
  ) async {
    return messages.map((msg) {
      final documentParts =
          msg.parts.whereType<models.DocumentPart>().toList();

      if (documentParts.isEmpty) return msg;

      final additionalTexts = <models.UIMessagePart>[];

      for (final doc in documentParts) {
        final promptText = '[Document: ${doc.fileName}]\n'
            '${doc.content}\n'
            '[/Document]';

        additionalTexts.add(models.UIMessagePart.text(content: promptText));
      }

      final newParts = [...msg.parts, ...additionalTexts];

      return msg.copyWith(parts: newParts);
    }).toList();
  }
}
