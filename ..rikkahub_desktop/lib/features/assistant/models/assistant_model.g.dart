// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomHeaderImpl _$$CustomHeaderImplFromJson(Map<String, dynamic> json) =>
    _$CustomHeaderImpl(
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$$CustomHeaderImplToJson(_$CustomHeaderImpl instance) =>
    <String, dynamic>{'key': instance.key, 'value': instance.value};

_$CustomBodyImpl _$$CustomBodyImplFromJson(Map<String, dynamic> json) =>
    _$CustomBodyImpl(
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$$CustomBodyImplToJson(_$CustomBodyImpl instance) =>
    <String, dynamic>{'key': instance.key, 'value': instance.value};

_$LocalToolOptionImpl _$$LocalToolOptionImplFromJson(
  Map<String, dynamic> json,
) => _$LocalToolOptionImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  enabled: json['enabled'] as bool? ?? true,
  description: json['description'] as String?,
);

Map<String, dynamic> _$$LocalToolOptionImplToJson(
  _$LocalToolOptionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'enabled': instance.enabled,
  'description': instance.description,
};

_$AssistantRegexImpl _$$AssistantRegexImplFromJson(Map<String, dynamic> json) =>
    _$AssistantRegexImpl(
      id: json['id'] as String,
      pattern: json['pattern'] as String,
      replacement: json['replacement'] as String,
      isGlobal: json['isGlobal'] as bool? ?? false,
      caseSensitive: json['caseSensitive'] as bool? ?? false,
      priority: (json['priority'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$AssistantRegexImplToJson(
  _$AssistantRegexImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'pattern': instance.pattern,
  'replacement': instance.replacement,
  'isGlobal': instance.isGlobal,
  'caseSensitive': instance.caseSensitive,
  'priority': instance.priority,
};

_$AssistantModelImpl _$$AssistantModelImplFromJson(Map<String, dynamic> json) =>
    _$AssistantModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      description: json['description'] as String?,
      chatModelId: json['chatModelId'] as String?,
      systemPrompt: json['systemPrompt'] as String? ?? '',
      temperature: (json['temperature'] as num?)?.toDouble() ?? 0.7,
      topP: (json['topP'] as num?)?.toDouble() ?? 1.0,
      contextMessageSize: (json['contextMessageSize'] as num?)?.toInt() ?? 20,
      streamOutput: json['streamOutput'] as bool? ?? true,
      enableMemory: json['enableMemory'] as bool? ?? false,
      useGlobalMemory: json['useGlobalMemory'] as bool? ?? false,
      thinkingBudget: (json['thinkingBudget'] as num?)?.toInt(),
      maxTokens: (json['maxTokens'] as num?)?.toInt(),
      customHeaders:
          (json['customHeaders'] as List<dynamic>?)
              ?.map((e) => CustomHeader.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      customBodies:
          (json['customBodies'] as List<dynamic>?)
              ?.map((e) => CustomBody.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      mcpServers:
          (json['mcpServers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
      localTools:
          (json['localTools'] as List<dynamic>?)
              ?.map((e) => LocalToolOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      modeInjectionIds:
          (json['modeInjectionIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      lorebookIds:
          (json['lorebookIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      enabledSkills:
          (json['enabledSkills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
      presetMessages:
          (json['presetMessages'] as List<dynamic>?)
              ?.map((e) => UIMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      regexes:
          (json['regexes'] as List<dynamic>?)
              ?.map((e) => AssistantRegex.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      quickReplies:
          (json['quickReplies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AssistantModelImplToJson(
  _$AssistantModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'avatar': instance.avatar,
  'description': instance.description,
  'chatModelId': instance.chatModelId,
  'systemPrompt': instance.systemPrompt,
  'temperature': instance.temperature,
  'topP': instance.topP,
  'contextMessageSize': instance.contextMessageSize,
  'streamOutput': instance.streamOutput,
  'enableMemory': instance.enableMemory,
  'useGlobalMemory': instance.useGlobalMemory,
  'thinkingBudget': instance.thinkingBudget,
  'maxTokens': instance.maxTokens,
  'customHeaders': instance.customHeaders,
  'customBodies': instance.customBodies,
  'mcpServers': instance.mcpServers.toList(),
  'localTools': instance.localTools,
  'modeInjectionIds': instance.modeInjectionIds,
  'lorebookIds': instance.lorebookIds,
  'enabledSkills': instance.enabledSkills.toList(),
  'presetMessages': instance.presetMessages,
  'regexes': instance.regexes,
  'quickReplies': instance.quickReplies,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
