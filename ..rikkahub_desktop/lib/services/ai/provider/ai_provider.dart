import 'dart:async';
import '../models/ai_models.dart';
import '../models/message_chunk.dart';
import '../models/text_generation_params.dart';

abstract class AiProvider {
  String get providerType;
  String get displayName;

  Future<List<ModelInfo>> listModels(dynamic setting);

  Stream<MessageChunk> streamText(
    dynamic setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  });

  Future<UIMessage> generateText(
    dynamic setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  });

  Future<bool> testConnection(dynamic setting);
}

class ModelInfo {
  final String id;
  final String name;
  final int? contextLength;
  final List<String>? capabilities;

  const ModelInfo({
    required this.id,
    required this.name,
    this.contextLength,
    this.capabilities,
  });

  bool get supportsVision => capabilities?.contains('vision') ?? false;
  bool get supportsToolUse => capabilities?.contains('tool_use') ?? false;
  bool get supportsThinking => capabilities?.contains('thinking') ?? false;
}
