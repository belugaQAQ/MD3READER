import '../models/ai_models.dart';
import 'transformer.dart';

class TransformerPipeline {
  final List<InputMessageTransformer> inputTransformers;
  final List<OutputMessageTransformer> outputTransformers;

  TransformerPipeline({
    this.inputTransformers = const [],
    this.outputTransformers = const [],
  });

  Future<List<UIMessage>> transformInput(
    List<UIMessage> messages,
    TransformerContext context,
  ) async {
    var result = messages;

    final sorted = List<InputMessageTransformer>.from(inputTransformers)
      ..sort((a, b) => a.priority.compareTo(b.priority));

    for (final transformer in sorted.where((t) => t.isEnabled)) {
      result = await transformer.transform(result, context);
    }

    return result;
  }

  Future<UIMessage?> transformVisual(
    UIMessage message,
    TransformerContext context,
  ) async {
    var current = message;

    for (final transformer in outputTransformers.where((t) => t.isEnabled)) {
      final result = await transformer.visualTransform(current, context);
      if (result != null) {
        current = result;
      }
    }

    return current;
  }

  Future<UIMessage> transformOutput(
    UIMessage message,
    TransformerContext context,
  ) async {
    var result = message;

    final sorted = List<OutputMessageTransformer>.from(outputTransformers)
      ..sort((a, b) => a.priority.compareTo(b.priority));

    for (final transformer in sorted.where((t) => t.isEnabled)) {
      result = await transformer.onGenerationFinish(result, context);
    }

    return result;
  }
}
