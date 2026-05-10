// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssistantImpl _$$AssistantImplFromJson(Map<String, dynamic> json) =>
    _$AssistantImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      avatar: json['avatar'] as String?,
      useAssistantAvatar: json['useAssistantAvatar'] as bool? ?? false,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      systemPrompt: json['systemPrompt'] as String? ?? '',
      temperature: (json['temperature'] as num?)?.toDouble(),
      topP: (json['topP'] as num?)?.toDouble(),
      contextMessageSize: (json['contextMessageSize'] as num?)?.toInt() ?? 0,
      streamOutput: json['streamOutput'] as bool? ?? true,
      enableMemory: json['enableMemory'] as bool? ?? false,
      useGlobalMemory: json['useGlobalMemory'] as bool? ?? false,
      enableRecentChatsReference:
          json['enableRecentChatsReference'] as bool? ?? false,
      messageTemplate: json['messageTemplate'] as String? ?? '{{ message }}',
      presetMessages:
          (json['presetMessages'] as List<dynamic>?)
              ?.map((e) => PresetMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      regexes:
          (json['regexes'] as List<dynamic>?)
              ?.map((e) => AssistantRegex.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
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
              ?.map((e) => e as String)
              .toList() ??
          const ['time_info'],
      background: json['background'] as String?,
      backgroundOpacity: (json['backgroundOpacity'] as num?)?.toDouble() ?? 1.0,
      modeInjectionIds:
          (json['modeInjectionIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
      lorebookIds:
          (json['lorebookIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
      enabledSkills:
          (json['enabledSkills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const {},
      enableTimeReminder: json['enableTimeReminder'] as bool? ?? false,
      modelId: json['modelId'] as String?,
      providerId: json['providerId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AssistantImplToJson(_$AssistantImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'avatar': instance.avatar,
      'useAssistantAvatar': instance.useAssistantAvatar,
      'tags': instance.tags,
      'systemPrompt': instance.systemPrompt,
      'temperature': instance.temperature,
      'topP': instance.topP,
      'contextMessageSize': instance.contextMessageSize,
      'streamOutput': instance.streamOutput,
      'enableMemory': instance.enableMemory,
      'useGlobalMemory': instance.useGlobalMemory,
      'enableRecentChatsReference': instance.enableRecentChatsReference,
      'messageTemplate': instance.messageTemplate,
      'presetMessages': instance.presetMessages,
      'regexes': instance.regexes,
      'thinkingBudget': instance.thinkingBudget,
      'maxTokens': instance.maxTokens,
      'customHeaders': instance.customHeaders,
      'customBodies': instance.customBodies,
      'mcpServers': instance.mcpServers.toList(),
      'localTools': instance.localTools,
      'background': instance.background,
      'backgroundOpacity': instance.backgroundOpacity,
      'modeInjectionIds': instance.modeInjectionIds.toList(),
      'lorebookIds': instance.lorebookIds.toList(),
      'enabledSkills': instance.enabledSkills.toList(),
      'enableTimeReminder': instance.enableTimeReminder,
      'modelId': instance.modelId,
      'providerId': instance.providerId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$PresetMessageImpl _$$PresetMessageImplFromJson(Map<String, dynamic> json) =>
    _$PresetMessageImpl(
      id: json['id'] as String,
      role: json['role'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$$PresetMessageImplToJson(_$PresetMessageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'content': instance.content,
    };

_$AssistantRegexImpl _$$AssistantRegexImplFromJson(Map<String, dynamic> json) =>
    _$AssistantRegexImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      enabled: json['enabled'] as bool? ?? true,
      findRegex: json['findRegex'] as String? ?? '',
      replaceString: json['replaceString'] as String? ?? '',
      affectingScope:
          (json['affectingScope'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$AssistantAffectScopeEnumMap, e))
              .toSet() ??
          const {},
      visualOnly: json['visualOnly'] as bool? ?? false,
    );

Map<String, dynamic> _$$AssistantRegexImplToJson(
  _$AssistantRegexImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'enabled': instance.enabled,
  'findRegex': instance.findRegex,
  'replaceString': instance.replaceString,
  'affectingScope': instance.affectingScope
      .map((e) => _$AssistantAffectScopeEnumMap[e]!)
      .toList(),
  'visualOnly': instance.visualOnly,
};

const _$AssistantAffectScopeEnumMap = {
  AssistantAffectScope.user: 'user',
  AssistantAffectScope.assistant: 'assistant',
};

_$CustomHeaderImpl _$$CustomHeaderImplFromJson(Map<String, dynamic> json) =>
    _$CustomHeaderImpl(
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$$CustomHeaderImplToJson(_$CustomHeaderImpl instance) =>
    <String, dynamic>{'key': instance.key, 'value': instance.value};

_$CustomBodyImpl _$$CustomBodyImplFromJson(Map<String, dynamic> json) =>
    _$CustomBodyImpl(key: json['key'] as String, value: json['value']);

Map<String, dynamic> _$$CustomBodyImplToJson(_$CustomBodyImpl instance) =>
    <String, dynamic>{'key': instance.key, 'value': instance.value};
