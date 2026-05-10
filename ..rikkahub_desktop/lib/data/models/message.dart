import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';
part 'message.g.dart';

enum MessageRole { user, assistant, system, tool }

enum ContentPartType { text, image, document, reasoning, toolCall, toolResult }

@freezed
class ContentPart with _$ContentPart {
  const factory ContentPart.text({
    required String text,
  }) = TextContentPart;

  const factory ContentPart.image({
    required String url,
    String? mimeType,
  }) = ImageContentPart;

  const factory ContentPart.document({
    required String filename,
    required String content,
  }) = DocumentContentPart;

  const factory ContentPart.reasoning({
    required String text,
  }) = ReasoningContentPart;

  const factory ContentPart.toolCall({
    required String id,
    required String name,
    required Map<String, dynamic> arguments,
  }) = ToolCallContentPart;

  const factory ContentPart.toolResult({
    required String toolCallId,
    required String content,
    @Default(false) bool isError,
  }) = ToolResultContentPart;

  factory ContentPart.fromJson(Map<String, dynamic> json) =>
      _$ContentPartFromJson(json);
}

@freezed
class UIMessage with _$UIMessage {
  const factory UIMessage({
    required String id,
    required MessageRole role,
    required List<ContentPart> content,
    String? modelId,
    int? inputTokens,
    int? outputTokens,
    DateTime? createdAt,
    Map<String, dynamic>? annotations,
  }) = _UIMessage;

  factory UIMessage.fromJson(Map<String, dynamic> json) =>
      _$UIMessageFromJson(json);
}

extension UIMessageX on UIMessage {
  bool get isUser => role == MessageRole.user;
  bool get isAssistant => role == MessageRole.assistant;
  bool get isSystem => role == MessageRole.system;
  bool get isTool => role == MessageRole.tool;

  String get textContent {
    return content
        .whereType<TextContentPart>()
        .map((e) => e.text)
        .join('\n');
  }
}
