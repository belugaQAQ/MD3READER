import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_models.freezed.dart';
part 'ai_models.g.dart';

enum MessageRole { system, user, assistant, tool }

@Freezed(unionKey: 'type', unionValueCase: FreezedUnionCase.pascal)
sealed class UIMessagePart with _$UIMessagePart {
  @FreezedUnionValue('Text')
  factory UIMessagePart.text({required String content}) = TextPart;
  @FreezedUnionValue('Image')
  factory UIMessagePart.image({
    required String url,
    String? base64,
    String? mimeType,
  }) = ImagePart;
  @FreezedUnionValue('Video')
  factory UIMessagePart.video({required String url}) = VideoPart;
  @FreezedUnionValue('Audio')
  factory UIMessagePart.audio({required String url}) = AudioPart;
  @FreezedUnionValue('Document')
  factory UIMessagePart.document({
    required String fileName,
    required String mimeType,
    required String content,
    int? pageCount,
  }) = DocumentPart;
  @FreezedUnionValue('Reasoning')
  factory UIMessagePart.reasoning({
    required String text,
    List<String>? signatures,
  }) = ReasoningPart;
  @FreezedUnionValue('Tool')
  factory UIMessagePart.tool({
    required String id,
    required String name,
    required Map<String, dynamic> input,
    String? output,
    @Default(ToolApprovalState.auto) ToolApprovalState approvalState,
  }) = ToolPart;

  factory UIMessagePart.fromJson(Map<String, dynamic> json) =>
      _$UIMessagePartFromJson(json);
}

enum ToolApprovalState { auto, pending, approved, denied, answered }

@freezed
class TokenUsage with _$TokenUsage {
  const factory TokenUsage({
    int? promptTokens,
    int? completionTokens,
    int? totalTokens,
  }) = _TokenUsage;

  factory TokenUsage.fromJson(Map<String, dynamic> json) =>
      _$TokenUsageFromJson(json);
}

@freezed
class UIMessage with _$UIMessage {
  const factory UIMessage({
    required String id,
    required MessageRole role,
    required List<UIMessagePart> parts,
    DateTime? createdAt,
    DateTime? finishedAt,
    String? modelId,
    TokenUsage? usage,
    String? translation,
  }) = _UIMessage;

  factory UIMessage.fromJson(Map<String, dynamic> json) =>
      _$UIMessageFromJson(json);

  factory UIMessage.userText(String id, String content) => UIMessage(
        id: id,
        role: MessageRole.user,
        parts: [UIMessagePart.text(content: content)],
        createdAt: DateTime.now(),
      );

  factory UIMessage.assistantText(String id, String content) => UIMessage(
        id: id,
        role: MessageRole.assistant,
        parts: [UIMessagePart.text(content: content)],
        createdAt: DateTime.now(),
      );

  factory UIMessage.systemText(String id, String content) => UIMessage(
        id: id,
        role: MessageRole.system,
        parts: [UIMessagePart.text(content: content)],
        createdAt: DateTime.now(),
      );
}
