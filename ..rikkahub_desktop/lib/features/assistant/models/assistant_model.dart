import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../services/ai/models/ai_models.dart';

part 'assistant_model.freezed.dart';
part 'assistant_model.g.dart';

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
    required String value,
  }) = _CustomBody;

  factory CustomBody.fromJson(Map<String, dynamic> json) =>
      _$CustomBodyFromJson(json);
}

@freezed
class LocalToolOption with _$LocalToolOption {
  const factory LocalToolOption({
    required String id,
    required String name,
    @Default(true) bool enabled,
    String? description,
  }) = _LocalToolOption;

  factory LocalToolOption.fromJson(Map<String, dynamic> json) =>
      _$LocalToolOptionFromJson(json);
}

@freezed
class AssistantRegex with _$AssistantRegex {
  const factory AssistantRegex({
    required String id,
    required String pattern,
    required String replacement,
    @Default(false) bool isGlobal,
    @Default(false) bool caseSensitive,
    int? priority,
  }) = _AssistantRegex;

  factory AssistantRegex.fromJson(Map<String, dynamic> json) =>
      _$AssistantRegexFromJson(json);
}

@freezed
class AssistantModel with _$AssistantModel {
  const factory AssistantModel({
    required String id,
    required String name,
    String? avatar,
    String? description,
    String? chatModelId,
    @Default('') String systemPrompt,
    @Default(0.7) double temperature,
    @Default(1.0) double topP,
    @Default(20) int contextMessageSize,
    @Default(true) bool streamOutput,
    @Default(false) bool enableMemory,
    @Default(false) bool useGlobalMemory,
    int? thinkingBudget,
    int? maxTokens,
    @Default([]) List<CustomHeader> customHeaders,
    @Default([]) List<CustomBody> customBodies,
    @Default({}) Set<String> mcpServers,
    @Default([]) List<LocalToolOption> localTools,
    @Default([]) List<String> modeInjectionIds,
    @Default([]) List<String> lorebookIds,
    @Default({}) Set<String> enabledSkills,
    @Default([]) List<UIMessage> presetMessages,
    @Default([]) List<AssistantRegex> regexes,
    @Default([]) List<String> quickReplies,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AssistantModel;

  factory AssistantModel.fromJson(Map<String, dynamic> json) =>
      _$AssistantModelFromJson(json);

  factory AssistantModel.create({
    required String id,
    required String name,
  }) {
    return AssistantModel(
      id: id,
      name: name,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
