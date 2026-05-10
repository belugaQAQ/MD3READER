import 'package:freezed_annotation/freezed_annotation.dart';

part 'assistant.freezed.dart';
part 'assistant.g.dart';

@freezed
class Assistant with _$Assistant {
  const factory Assistant({
    required String id,
    @Default('') String name,
    String? description,
    String? avatar,
    @Default(false) bool useAssistantAvatar,
    @Default([]) List<String> tags,
    @Default('') String systemPrompt,
    double? temperature,
    double? topP,
    @Default(0) int contextMessageSize,
    @Default(true) bool streamOutput,
    @Default(false) bool enableMemory,
    @Default(false) bool useGlobalMemory,
    @Default(false) bool enableRecentChatsReference,
    @Default('{{ message }}') String messageTemplate,
    @Default([]) List<PresetMessage> presetMessages,
    @Default([]) List<AssistantRegex> regexes,
    int? thinkingBudget,
    int? maxTokens,
    @Default([]) List<CustomHeader> customHeaders,
    @Default([]) List<CustomBody> customBodies,
    @Default({}) Set<String> mcpServers,
    @Default(['time_info']) List<String> localTools,
    String? background,
    @Default(1.0) double backgroundOpacity,
    @Default({}) Set<String> modeInjectionIds,
    @Default({}) Set<String> lorebookIds,
    @Default({}) Set<String> enabledSkills,
    @Default(false) bool enableTimeReminder,
    String? modelId,
    String? providerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Assistant;

  factory Assistant.fromJson(Map<String, dynamic> json) =>
      _$AssistantFromJson(json);
}

@freezed
class PresetMessage with _$PresetMessage {
  const factory PresetMessage({
    required String id,
    required String role,
    required String content,
  }) = _PresetMessage;

  factory PresetMessage.fromJson(Map<String, dynamic> json) =>
      _$PresetMessageFromJson(json);
}

enum AssistantAffectScope { user, assistant }

@freezed
class AssistantRegex with _$AssistantRegex {
  const factory AssistantRegex({
    required String id,
    @Default('') String name,
    @Default(true) bool enabled,
    @Default('') String findRegex,
    @Default('') String replaceString,
    @Default({}) Set<AssistantAffectScope> affectingScope,
    @Default(false) bool visualOnly,
  }) = _AssistantRegex;

  factory AssistantRegex.fromJson(Map<String, dynamic> json) =>
      _$AssistantRegexFromJson(json);
}

@freezed
class CustomHeader with _$CustomHeader {
  const factory CustomHeader({
    required String key,
    required String value,
  }) = _CustomHeader;

  factory CustomHeader.fromJson(Map<String, dynamic> json) =>
      _$CustomHeaderFromJson(json);
}

@freezed
class CustomBody with _$CustomBody {
  const factory CustomBody({
    required String key,
    required dynamic value,
  }) = _CustomBody;

  factory CustomBody.fromJson(Map<String, dynamic> json) =>
      _$CustomBodyFromJson(json);
}
