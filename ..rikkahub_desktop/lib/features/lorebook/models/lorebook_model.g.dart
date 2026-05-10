// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lorebook_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LorebookEntryImpl _$$LorebookEntryImplFromJson(Map<String, dynamic> json) =>
    _$LorebookEntryImpl(
      id: json['id'] as String,
      content: json['content'] as String,
      keywords:
          (json['keywords'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      regexPattern: json['regexPattern'] as String?,
      useRegex: json['useRegex'] as bool? ?? false,
      position:
          $enumDecodeNullable(_$InjectionPositionEnumMap, json['position']) ??
          InjectionPosition.topOfChat,
      depth: (json['depth'] as num?)?.toInt(),
      priority: (json['priority'] as num?)?.toInt() ?? 0,
      scanDepth: (json['scanDepth'] as num?)?.toInt() ?? 100,
      caseSensitive: json['caseSensitive'] as bool? ?? true,
      alwaysActive: json['alwaysActive'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$$LorebookEntryImplToJson(_$LorebookEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'keywords': instance.keywords,
      'regexPattern': instance.regexPattern,
      'useRegex': instance.useRegex,
      'position': _$InjectionPositionEnumMap[instance.position]!,
      'depth': instance.depth,
      'priority': instance.priority,
      'scanDepth': instance.scanDepth,
      'caseSensitive': instance.caseSensitive,
      'alwaysActive': instance.alwaysActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'comment': instance.comment,
    };

const _$InjectionPositionEnumMap = {
  InjectionPosition.beforeSystemPrompt: 'beforeSystemPrompt',
  InjectionPosition.afterSystemPrompt: 'afterSystemPrompt',
  InjectionPosition.topOfChat: 'topOfChat',
  InjectionPosition.bottomOfChat: 'bottomOfChat',
  InjectionPosition.atDepth: 'atDepth',
};

_$LorebookImpl _$$LorebookImplFromJson(Map<String, dynamic> json) =>
    _$LorebookImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map((e) => LorebookEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$LorebookImplToJson(_$LorebookImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'entries': instance.entries,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
