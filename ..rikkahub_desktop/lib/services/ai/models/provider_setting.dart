import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_setting.freezed.dart';
part 'provider_setting.g.dart';

@freezed
class ApiKeyConfig with _$ApiKeyConfig {
  const factory ApiKeyConfig({
    required String key,
    @Default(true) bool isEnabled,
  }) = _ApiKeyConfig;

  factory ApiKeyConfig.fromJson(Map<String, dynamic> json) =>
      _$ApiKeyConfigFromJson(json);
}

@freezed
class CustomHeader with _$CustomHeader {
  const factory CustomHeader({
    required String name,
    required String value,
  }) = _CustomHeader;

  factory CustomHeader.fromJson(Map<String, dynamic> json) =>
      _$CustomHeaderFromJson(json);
}

@freezed
class ProviderSetting with _$ProviderSetting {
  const factory ProviderSetting({
    required String id,
    required String name,
    required String type,
    required String apiUrl,
    required List<ApiKeyConfig> apiKeys,
    @Default(0) int currentKeyIndex,
    @Default([]) List<CustomHeader> customHeaders,
    String? customBody,
    @Default(true) bool streamOutput,
    @Default(false) bool useResponsesApi,
    @Default(Duration(seconds: 60)) Duration connectTimeout,
    @Default(Duration(seconds: 120)) Duration receiveTimeout,
  }) = _ProviderSetting;

  factory ProviderSetting.fromJson(Map<String, dynamic> json) =>
      _$ProviderSettingFromJson(json);
}

extension ProviderSettingX on ProviderSetting {
  String get currentKey {
    if (apiKeys.isEmpty) return '';
    final idx = currentKeyIndex >= apiKeys.length ? 0 : currentKeyIndex;
    return apiKeys[idx].key;
  }

  ProviderSetting rotateKey() {
    if (apiKeys.length <= 1) return this;
    return copyWith(currentKeyIndex: (currentKeyIndex + 1) % apiKeys.length);
  }
}
