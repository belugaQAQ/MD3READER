import 'package:freezed_annotation/freezed_annotation.dart';
import 'ai_models.dart';

part 'message_chunk.freezed.dart';
part 'message_chunk.g.dart';

@freezed
class MessageChunk with _$MessageChunk {
  const factory MessageChunk({
    String? delta,
    List<UIMessagePart>? parts,
    String? reasoningDelta,
    String? toolCallId,
    String? toolCallName,
    Map<String, dynamic>? toolCallInput,
    String? toolCallOutput,
    @Default(false) bool isFinished,
    TokenUsage? tokenUsage,
    String? modelId,
    String? error,
  }) = _MessageChunk;

  factory MessageChunk.fromJson(Map<String, dynamic> json) =>
      _$MessageChunkFromJson(json);
}
