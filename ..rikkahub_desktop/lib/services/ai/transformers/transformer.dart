import '../models/ai_models.dart';

class TransformerContext {
  final String assistantId;
  final String? conversationId;
  final DateTime now;
  final Map<String, dynamic> extraData;

  TransformerContext({
    required this.assistantId,
    this.conversationId,
    DateTime? now,
    Map<String, dynamic>? extraData,
  }) : now = now ?? DateTime.now(), extraData = extraData ?? {};
}

abstract class InputMessageTransformer {
  String get name;

  int get priority;

  bool get isEnabled;

  Future<List<UIMessage>> transform(
    List<UIMessage> messages,
    TransformerContext context,
  );
}

abstract class OutputMessageTransformer {
  String get name;

  int get priority;

  bool get isEnabled;

  Future<UIMessage?> visualTransform(
    UIMessage message,
    TransformerContext context,
  );

  Future<UIMessage> onGenerationFinish(
    UIMessage message,
    TransformerContext context,
  );
}
