// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ApiKeyConfig _$ApiKeyConfigFromJson(Map<String, dynamic> json) {
  return _ApiKeyConfig.fromJson(json);
}

/// @nodoc
mixin _$ApiKeyConfig {
  String get key => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;

  /// Serializes this ApiKeyConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiKeyConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiKeyConfigCopyWith<ApiKeyConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiKeyConfigCopyWith<$Res> {
  factory $ApiKeyConfigCopyWith(
    ApiKeyConfig value,
    $Res Function(ApiKeyConfig) then,
  ) = _$ApiKeyConfigCopyWithImpl<$Res, ApiKeyConfig>;
  @useResult
  $Res call({String key, bool isEnabled});
}

/// @nodoc
class _$ApiKeyConfigCopyWithImpl<$Res, $Val extends ApiKeyConfig>
    implements $ApiKeyConfigCopyWith<$Res> {
  _$ApiKeyConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiKeyConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? isEnabled = null}) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApiKeyConfigImplCopyWith<$Res>
    implements $ApiKeyConfigCopyWith<$Res> {
  factory _$$ApiKeyConfigImplCopyWith(
    _$ApiKeyConfigImpl value,
    $Res Function(_$ApiKeyConfigImpl) then,
  ) = __$$ApiKeyConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, bool isEnabled});
}

/// @nodoc
class __$$ApiKeyConfigImplCopyWithImpl<$Res>
    extends _$ApiKeyConfigCopyWithImpl<$Res, _$ApiKeyConfigImpl>
    implements _$$ApiKeyConfigImplCopyWith<$Res> {
  __$$ApiKeyConfigImplCopyWithImpl(
    _$ApiKeyConfigImpl _value,
    $Res Function(_$ApiKeyConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiKeyConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? isEnabled = null}) {
    return _then(
      _$ApiKeyConfigImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiKeyConfigImpl implements _ApiKeyConfig {
  const _$ApiKeyConfigImpl({required this.key, this.isEnabled = true});

  factory _$ApiKeyConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiKeyConfigImplFromJson(json);

  @override
  final String key;
  @override
  @JsonKey()
  final bool isEnabled;

  @override
  String toString() {
    return 'ApiKeyConfig(key: $key, isEnabled: $isEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiKeyConfigImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, isEnabled);

  /// Create a copy of ApiKeyConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiKeyConfigImplCopyWith<_$ApiKeyConfigImpl> get copyWith =>
      __$$ApiKeyConfigImplCopyWithImpl<_$ApiKeyConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiKeyConfigImplToJson(this);
  }
}

abstract class _ApiKeyConfig implements ApiKeyConfig {
  const factory _ApiKeyConfig({
    required final String key,
    final bool isEnabled,
  }) = _$ApiKeyConfigImpl;

  factory _ApiKeyConfig.fromJson(Map<String, dynamic> json) =
      _$ApiKeyConfigImpl.fromJson;

  @override
  String get key;
  @override
  bool get isEnabled;

  /// Create a copy of ApiKeyConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiKeyConfigImplCopyWith<_$ApiKeyConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomHeader _$CustomHeaderFromJson(Map<String, dynamic> json) {
  return _CustomHeader.fromJson(json);
}

/// @nodoc
mixin _$CustomHeader {
  String get name => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;

  /// Serializes this CustomHeader to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomHeaderCopyWith<CustomHeader> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomHeaderCopyWith<$Res> {
  factory $CustomHeaderCopyWith(
    CustomHeader value,
    $Res Function(CustomHeader) then,
  ) = _$CustomHeaderCopyWithImpl<$Res, CustomHeader>;
  @useResult
  $Res call({String name, String value});
}

/// @nodoc
class _$CustomHeaderCopyWithImpl<$Res, $Val extends CustomHeader>
    implements $CustomHeaderCopyWith<$Res> {
  _$CustomHeaderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? value = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomHeaderImplCopyWith<$Res>
    implements $CustomHeaderCopyWith<$Res> {
  factory _$$CustomHeaderImplCopyWith(
    _$CustomHeaderImpl value,
    $Res Function(_$CustomHeaderImpl) then,
  ) = __$$CustomHeaderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String value});
}

/// @nodoc
class __$$CustomHeaderImplCopyWithImpl<$Res>
    extends _$CustomHeaderCopyWithImpl<$Res, _$CustomHeaderImpl>
    implements _$$CustomHeaderImplCopyWith<$Res> {
  __$$CustomHeaderImplCopyWithImpl(
    _$CustomHeaderImpl _value,
    $Res Function(_$CustomHeaderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? value = null}) {
    return _then(
      _$CustomHeaderImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomHeaderImpl implements _CustomHeader {
  const _$CustomHeaderImpl({required this.name, required this.value});

  factory _$CustomHeaderImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomHeaderImplFromJson(json);

  @override
  final String name;
  @override
  final String value;

  @override
  String toString() {
    return 'CustomHeader(name: $name, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomHeaderImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, value);

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomHeaderImplCopyWith<_$CustomHeaderImpl> get copyWith =>
      __$$CustomHeaderImplCopyWithImpl<_$CustomHeaderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomHeaderImplToJson(this);
  }
}

abstract class _CustomHeader implements CustomHeader {
  const factory _CustomHeader({
    required final String name,
    required final String value,
  }) = _$CustomHeaderImpl;

  factory _CustomHeader.fromJson(Map<String, dynamic> json) =
      _$CustomHeaderImpl.fromJson;

  @override
  String get name;
  @override
  String get value;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomHeaderImplCopyWith<_$CustomHeaderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProviderSetting _$ProviderSettingFromJson(Map<String, dynamic> json) {
  return _ProviderSetting.fromJson(json);
}

/// @nodoc
mixin _$ProviderSetting {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get apiUrl => throw _privateConstructorUsedError;
  List<ApiKeyConfig> get apiKeys => throw _privateConstructorUsedError;
  int get currentKeyIndex => throw _privateConstructorUsedError;
  List<CustomHeader> get customHeaders => throw _privateConstructorUsedError;
  String? get customBody => throw _privateConstructorUsedError;
  bool get streamOutput => throw _privateConstructorUsedError;
  bool get useResponsesApi => throw _privateConstructorUsedError;
  Duration get connectTimeout => throw _privateConstructorUsedError;
  Duration get receiveTimeout => throw _privateConstructorUsedError;

  /// Serializes this ProviderSetting to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProviderSettingCopyWith<ProviderSetting> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProviderSettingCopyWith<$Res> {
  factory $ProviderSettingCopyWith(
    ProviderSetting value,
    $Res Function(ProviderSetting) then,
  ) = _$ProviderSettingCopyWithImpl<$Res, ProviderSetting>;
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    String apiUrl,
    List<ApiKeyConfig> apiKeys,
    int currentKeyIndex,
    List<CustomHeader> customHeaders,
    String? customBody,
    bool streamOutput,
    bool useResponsesApi,
    Duration connectTimeout,
    Duration receiveTimeout,
  });
}

/// @nodoc
class _$ProviderSettingCopyWithImpl<$Res, $Val extends ProviderSetting>
    implements $ProviderSettingCopyWith<$Res> {
  _$ProviderSettingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? apiUrl = null,
    Object? apiKeys = null,
    Object? currentKeyIndex = null,
    Object? customHeaders = null,
    Object? customBody = freezed,
    Object? streamOutput = null,
    Object? useResponsesApi = null,
    Object? connectTimeout = null,
    Object? receiveTimeout = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            apiUrl: null == apiUrl
                ? _value.apiUrl
                : apiUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKeys: null == apiKeys
                ? _value.apiKeys
                : apiKeys // ignore: cast_nullable_to_non_nullable
                      as List<ApiKeyConfig>,
            currentKeyIndex: null == currentKeyIndex
                ? _value.currentKeyIndex
                : currentKeyIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            customHeaders: null == customHeaders
                ? _value.customHeaders
                : customHeaders // ignore: cast_nullable_to_non_nullable
                      as List<CustomHeader>,
            customBody: freezed == customBody
                ? _value.customBody
                : customBody // ignore: cast_nullable_to_non_nullable
                      as String?,
            streamOutput: null == streamOutput
                ? _value.streamOutput
                : streamOutput // ignore: cast_nullable_to_non_nullable
                      as bool,
            useResponsesApi: null == useResponsesApi
                ? _value.useResponsesApi
                : useResponsesApi // ignore: cast_nullable_to_non_nullable
                      as bool,
            connectTimeout: null == connectTimeout
                ? _value.connectTimeout
                : connectTimeout // ignore: cast_nullable_to_non_nullable
                      as Duration,
            receiveTimeout: null == receiveTimeout
                ? _value.receiveTimeout
                : receiveTimeout // ignore: cast_nullable_to_non_nullable
                      as Duration,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProviderSettingImplCopyWith<$Res>
    implements $ProviderSettingCopyWith<$Res> {
  factory _$$ProviderSettingImplCopyWith(
    _$ProviderSettingImpl value,
    $Res Function(_$ProviderSettingImpl) then,
  ) = __$$ProviderSettingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    String apiUrl,
    List<ApiKeyConfig> apiKeys,
    int currentKeyIndex,
    List<CustomHeader> customHeaders,
    String? customBody,
    bool streamOutput,
    bool useResponsesApi,
    Duration connectTimeout,
    Duration receiveTimeout,
  });
}

/// @nodoc
class __$$ProviderSettingImplCopyWithImpl<$Res>
    extends _$ProviderSettingCopyWithImpl<$Res, _$ProviderSettingImpl>
    implements _$$ProviderSettingImplCopyWith<$Res> {
  __$$ProviderSettingImplCopyWithImpl(
    _$ProviderSettingImpl _value,
    $Res Function(_$ProviderSettingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? apiUrl = null,
    Object? apiKeys = null,
    Object? currentKeyIndex = null,
    Object? customHeaders = null,
    Object? customBody = freezed,
    Object? streamOutput = null,
    Object? useResponsesApi = null,
    Object? connectTimeout = null,
    Object? receiveTimeout = null,
  }) {
    return _then(
      _$ProviderSettingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        apiUrl: null == apiUrl
            ? _value.apiUrl
            : apiUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKeys: null == apiKeys
            ? _value._apiKeys
            : apiKeys // ignore: cast_nullable_to_non_nullable
                  as List<ApiKeyConfig>,
        currentKeyIndex: null == currentKeyIndex
            ? _value.currentKeyIndex
            : currentKeyIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        customHeaders: null == customHeaders
            ? _value._customHeaders
            : customHeaders // ignore: cast_nullable_to_non_nullable
                  as List<CustomHeader>,
        customBody: freezed == customBody
            ? _value.customBody
            : customBody // ignore: cast_nullable_to_non_nullable
                  as String?,
        streamOutput: null == streamOutput
            ? _value.streamOutput
            : streamOutput // ignore: cast_nullable_to_non_nullable
                  as bool,
        useResponsesApi: null == useResponsesApi
            ? _value.useResponsesApi
            : useResponsesApi // ignore: cast_nullable_to_non_nullable
                  as bool,
        connectTimeout: null == connectTimeout
            ? _value.connectTimeout
            : connectTimeout // ignore: cast_nullable_to_non_nullable
                  as Duration,
        receiveTimeout: null == receiveTimeout
            ? _value.receiveTimeout
            : receiveTimeout // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProviderSettingImpl implements _ProviderSetting {
  const _$ProviderSettingImpl({
    required this.id,
    required this.name,
    required this.type,
    required this.apiUrl,
    required final List<ApiKeyConfig> apiKeys,
    this.currentKeyIndex = 0,
    final List<CustomHeader> customHeaders = const [],
    this.customBody,
    this.streamOutput = true,
    this.useResponsesApi = false,
    this.connectTimeout = const Duration(seconds: 60),
    this.receiveTimeout = const Duration(seconds: 120),
  }) : _apiKeys = apiKeys,
       _customHeaders = customHeaders;

  factory _$ProviderSettingImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProviderSettingImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String type;
  @override
  final String apiUrl;
  final List<ApiKeyConfig> _apiKeys;
  @override
  List<ApiKeyConfig> get apiKeys {
    if (_apiKeys is EqualUnmodifiableListView) return _apiKeys;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_apiKeys);
  }

  @override
  @JsonKey()
  final int currentKeyIndex;
  final List<CustomHeader> _customHeaders;
  @override
  @JsonKey()
  List<CustomHeader> get customHeaders {
    if (_customHeaders is EqualUnmodifiableListView) return _customHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customHeaders);
  }

  @override
  final String? customBody;
  @override
  @JsonKey()
  final bool streamOutput;
  @override
  @JsonKey()
  final bool useResponsesApi;
  @override
  @JsonKey()
  final Duration connectTimeout;
  @override
  @JsonKey()
  final Duration receiveTimeout;

  @override
  String toString() {
    return 'ProviderSetting(id: $id, name: $name, type: $type, apiUrl: $apiUrl, apiKeys: $apiKeys, currentKeyIndex: $currentKeyIndex, customHeaders: $customHeaders, customBody: $customBody, streamOutput: $streamOutput, useResponsesApi: $useResponsesApi, connectTimeout: $connectTimeout, receiveTimeout: $receiveTimeout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProviderSettingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.apiUrl, apiUrl) || other.apiUrl == apiUrl) &&
            const DeepCollectionEquality().equals(other._apiKeys, _apiKeys) &&
            (identical(other.currentKeyIndex, currentKeyIndex) ||
                other.currentKeyIndex == currentKeyIndex) &&
            const DeepCollectionEquality().equals(
              other._customHeaders,
              _customHeaders,
            ) &&
            (identical(other.customBody, customBody) ||
                other.customBody == customBody) &&
            (identical(other.streamOutput, streamOutput) ||
                other.streamOutput == streamOutput) &&
            (identical(other.useResponsesApi, useResponsesApi) ||
                other.useResponsesApi == useResponsesApi) &&
            (identical(other.connectTimeout, connectTimeout) ||
                other.connectTimeout == connectTimeout) &&
            (identical(other.receiveTimeout, receiveTimeout) ||
                other.receiveTimeout == receiveTimeout));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    apiUrl,
    const DeepCollectionEquality().hash(_apiKeys),
    currentKeyIndex,
    const DeepCollectionEquality().hash(_customHeaders),
    customBody,
    streamOutput,
    useResponsesApi,
    connectTimeout,
    receiveTimeout,
  );

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProviderSettingImplCopyWith<_$ProviderSettingImpl> get copyWith =>
      __$$ProviderSettingImplCopyWithImpl<_$ProviderSettingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProviderSettingImplToJson(this);
  }
}

abstract class _ProviderSetting implements ProviderSetting {
  const factory _ProviderSetting({
    required final String id,
    required final String name,
    required final String type,
    required final String apiUrl,
    required final List<ApiKeyConfig> apiKeys,
    final int currentKeyIndex,
    final List<CustomHeader> customHeaders,
    final String? customBody,
    final bool streamOutput,
    final bool useResponsesApi,
    final Duration connectTimeout,
    final Duration receiveTimeout,
  }) = _$ProviderSettingImpl;

  factory _ProviderSetting.fromJson(Map<String, dynamic> json) =
      _$ProviderSettingImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get type;
  @override
  String get apiUrl;
  @override
  List<ApiKeyConfig> get apiKeys;
  @override
  int get currentKeyIndex;
  @override
  List<CustomHeader> get customHeaders;
  @override
  String? get customBody;
  @override
  bool get streamOutput;
  @override
  bool get useResponsesApi;
  @override
  Duration get connectTimeout;
  @override
  Duration get receiveTimeout;

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProviderSettingImplCopyWith<_$ProviderSettingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
