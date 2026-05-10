import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_setting.freezed.dart';
part 'provider_setting.g.dart';

enum ProviderType { openai, google, anthropic, custom }

enum ModelType { chat, embedding, image }

enum ModelAbility { tool, reasoning }

enum Modality { text, image }

@freezed
class ProviderSetting with _$ProviderSetting {
  const factory ProviderSetting({
    required String id,
    required String name,
    required ProviderType type,
    required String baseUrl,
    required String apiKey,
    @Default([]) List<ModelConfig> models,
    @Default(true) bool isEnabled,
    @Default(30) int requestTimeout,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProviderSetting;

  factory ProviderSetting.fromJson(Map<String, dynamic> json) =>
      _$ProviderSettingFromJson(json);
}

@freezed
class ModelConfig with _$ModelConfig {
  const factory ModelConfig({
    required String id,
    required String modelId,
    required String displayName,
    @Default(ModelType.chat) ModelType type,
    @Default([Modality.text]) List<Modality> inputModalities,
    @Default([Modality.text]) List<Modality> outputModalities,
    @Default([]) List<ModelAbility> abilities,
    int? contextLength,
    String? providerId,
  }) = _ModelConfig;

  factory ModelConfig.fromJson(Map<String, dynamic> json) =>
      _$ModelConfigFromJson(json);
}
