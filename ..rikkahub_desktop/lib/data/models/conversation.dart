import 'package:freezed_annotation/freezed_annotation.dart';
import '../../services/ai/models/ai_models.dart';

part 'conversation.freezed.dart';
part 'conversation.g.dart';

@freezed
class Conversation with _$Conversation {
  const factory Conversation({
    required String id,
    required String title,
    required String assistantId,
    @Default([]) List<MessageNode> messages,
    @Default(false) bool isPinned,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Conversation;

  factory Conversation.fromJson(Map<String, dynamic> json) =>
      _$ConversationFromJson(json);
}

@freezed
class MessageNode with _$MessageNode {
  const factory MessageNode({
    required String id,
    required List<UIMessage> messages,
    @Default(0) int selectIndex,
  }) = _MessageNode;

  factory MessageNode.fromJson(Map<String, dynamic> json) =>
      _$MessageNodeFromJson(json);
}
