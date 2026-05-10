// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConversationImpl _$$ConversationImplFromJson(Map<String, dynamic> json) =>
    _$ConversationImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      assistantId: json['assistantId'] as String,
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => MessageNode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isPinned: json['isPinned'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ConversationImplToJson(_$ConversationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'assistantId': instance.assistantId,
      'messages': instance.messages,
      'isPinned': instance.isPinned,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$MessageNodeImpl _$$MessageNodeImplFromJson(Map<String, dynamic> json) =>
    _$MessageNodeImpl(
      id: json['id'] as String,
      messages: (json['messages'] as List<dynamic>)
          .map((e) => UIMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
      selectIndex: (json['selectIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$MessageNodeImplToJson(_$MessageNodeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'messages': instance.messages,
      'selectIndex': instance.selectIndex,
    };
