import '../../models/ai_models.dart' as models;
import '../transformer.dart';

typedef OcrFunction = Future<String> Function({
  required String imagePath,
  required String? base64Data,
  required String? mimeType,
});

class OcrTransformer implements InputMessageTransformer {
  final bool enabled;
  final OcrFunction ocrFunction;

  OcrTransformer({
    this.enabled = true,
    required this.ocrFunction,
  });

  @override
  String get name => 'OCR';

  @override
  int get priority => 20;

  @override
  bool get isEnabled => enabled;

  @override
  Future<List<models.UIMessage>> transform(
    List<models.UIMessage> messages,
    TransformerContext context,
  ) async {
    final results = <models.UIMessage>[];

    for (final message in messages) {
      final imageParts =
          message.parts.whereType<models.ImagePart>().toList();

      if (imageParts.isEmpty) {
        results.add(message);
        continue;
      }

      final additionalParts = <models.UIMessagePart>[];

      for (final image in imageParts) {
        try {
          final ocrText = await ocrFunction(
            imagePath: image.url,
            base64Data: image.base64,
            mimeType: image.mimeType,
          );

          if (ocrText.isNotEmpty) {
            additionalParts.add(
              models.UIMessagePart.text(
                content: '[OCR Result]\n$ocrText\n[/OCR]',
              ),
            );
          }
        } catch (e) {
          additionalParts.add(
            models.UIMessagePart.text(
              content: '[OCR Error] Failed to extract text from image: $e',
            ),
          );
        }
      }

      final newParts = [...message.parts, ...additionalParts];
      results.add(message.copyWith(parts: newParts));
    }

    return results;
  }
}
