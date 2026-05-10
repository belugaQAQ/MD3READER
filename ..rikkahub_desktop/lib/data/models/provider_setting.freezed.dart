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

ProviderSetting _$ProviderSettingFromJson(Map<String, dynamic> json) {
  return _ProviderSetting.fromJson(json);
}

/// @nodoc
mixin _$ProviderSetting {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  ProviderType get type => throw _privateConstructorUsedError;
  String get baseUrl => throw _privateConstructorUsedError;
  String get apiKey => throw _privateConstructorUsedError;
  List<ModelConfig> get models => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  int get requestTimeout => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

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
    ProviderType type,
    String baseUrl,
    String apiKey,
    List<ModelConfig> models,
    bool isEnabled,
    int requestTimeout,
    DateTime? createdAt,
    DateTime? updatedAt,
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
    Object? baseUrl = null,
    Object? apiKey = null,
    Object? models = null,
    Object? isEnabled = null,
    Object? requestTimeout = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
                      as ProviderType,
            baseUrl: null == baseUrl
                ? _value.baseUrl
                : baseUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            models: null == models
                ? _value.models
                : models // ignore: cast_nullable_to_non_nullable
                      as List<ModelConfig>,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            requestTimeout: null == requestTimeout
                ? _value.requestTimeout
                : requestTimeout // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    ProviderType type,
    String baseUrl,
    String apiKey,
    List<ModelConfig> models,
    bool isEnabled,
    int requestTimeout,
    DateTime? createdAt,
    DateTime? updatedAt,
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
    Object? baseUrl = null,
    Object? apiKey = null,
    Object? models = null,
    Object? isEnabled = null,
    Object? requestTimeout = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
                  as ProviderType,
        baseUrl: null == baseUrl
            ? _value.baseUrl
            : baseUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        models: null == models
            ? _value._models
            : models // ignore: cast_nullable_to_non_nullable
                  as List<ModelConfig>,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        requestTimeout: null == requestTimeout
            ? _value.requestTimeout
            : requestTimeout // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
    required this.baseUrl,
    required this.apiKey,
    final List<ModelConfig> models = const [],
    this.isEnabled = true,
    this.requestTimeout = 30,
    this.createdAt,
    this.updatedAt,
  }) : _models = models;

  factory _$ProviderSettingImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProviderSettingImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final ProviderType type;
  @override
  final String baseUrl;
  @override
  final String apiKey;
  final List<ModelConfig> _models;
  @override
  @JsonKey()
  List<ModelConfig> get models {
    if (_models is EqualUnmodifiableListView) return _models;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_models);
  }

  @override
  @JsonKey()
  final bool isEnabled;
  @override
  @JsonKey()
  final int requestTimeout;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ProviderSetting(id: $id, name: $name, type: $type, baseUrl: $baseUrl, apiKey: $apiKey, models: $models, isEnabled: $isEnabled, requestTimeout: $requestTimeout, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProviderSettingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            const DeepCollectionEquality().equals(other._models, _models) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.requestTimeout, requestTimeout) ||
                other.requestTimeout == requestTimeout) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    type,
    baseUrl,
    apiKey,
    const DeepCollectionEquality().hash(_models),
    isEnabled,
    requestTimeout,
    createdAt,
    updatedAt,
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
    required final ProviderType type,
    required final String baseUrl,
    required final String apiKey,
    final List<ModelConfig> models,
    final bool isEnabled,
    final int requestTimeout,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$ProviderSettingImpl;

  factory _ProviderSetting.fromJson(Map<String, dynamic> json) =
      _$ProviderSettingImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  ProviderType get type;
  @override
  String get baseUrl;
  @override
  String get apiKey;
  @override
  List<ModelConfig> get models;
  @override
  bool get isEnabled;
  @override
  int get requestTimeout;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProviderSettingImplCopyWith<_$ProviderSettingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ModelConfig _$ModelConfigFromJson(Map<String, dynamic> json) {
  return _ModelConfig.fromJson(json);
}

/// @nodoc
mixin _$ModelConfig {
  String get id => throw _privateConstructorUsedError;
  String get modelId => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  ModelType get type => throw _privateConstructorUsedError;
  List<Modality> get inputModalities => throw _privateConstructorUsedError;
  List<Modality> get outputModalities => throw _privateConstructorUsedError;
  List<ModelAbility> get abilities => throw _privateConstructorUsedError;
  int? get contextLength => throw _privateConstructorUsedError;
  String? get providerId => throw _privateConstructorUsedError;

  /// Serializes this ModelConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModelConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModelConfigCopyWith<ModelConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModelConfigCopyWith<$Res> {
  factory $ModelConfigCopyWith(
    ModelConfig value,
    $Res Function(ModelConfig) then,
  ) = _$ModelConfigCopyWithImpl<$Res, ModelConfig>;
  @useResult
  $Res call({
    String id,
    String modelId,
    String displayName,
    ModelType type,
    List<Modality> inputModalities,
    List<Modality> outputModalities,
    List<ModelAbility> abilities,
    int? contextLength,
    String? providerId,
  });
}

/// @nodoc
class _$ModelConfigCopyWithImpl<$Res, $Val extends ModelConfig>
    implements $ModelConfigCopyWith<$Res> {
  _$ModelConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModelConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? modelId = null,
    Object? displayName = null,
    Object? type = null,
    Object? inputModalities = null,
    Object? outputModalities = null,
    Object? abilities = null,
    Object? contextLength = freezed,
    Object? providerId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            modelId: null == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as ModelType,
            inputModalities: null == inputModalities
                ? _value.inputModalities
                : inputModalities // ignore: cast_nullable_to_non_nullable
                      as List<Modality>,
            outputModalities: null == outputModalities
                ? _value.outputModalities
                : outputModalities // ignore: cast_nullable_to_non_nullable
                      as List<Modality>,
            abilities: null == abilities
                ? _value.abilities
                : abilities // ignore: cast_nullable_to_non_nullable
                      as List<ModelAbility>,
            contextLength: freezed == contextLength
                ? _value.contextLength
                : contextLength // ignore: cast_nullable_to_non_nullable
                      as int?,
            providerId: freezed == providerId
                ? _value.providerId
                : providerId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModelConfigImplCopyWith<$Res>
    implements $ModelConfigCopyWith<$Res> {
  factory _$$ModelConfigImplCopyWith(
    _$ModelConfigImpl value,
    $Res Function(_$ModelConfigImpl) then,
  ) = __$$ModelConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String modelId,
    String displayName,
    ModelType type,
    List<Modality> inputModalities,
    List<Modality> outputModalities,
    List<ModelAbility> abilities,
    int? contextLength,
    String? providerId,
  });
}

/// @nodoc
class __$$ModelConfigImplCopyWithImpl<$Res>
    extends _$ModelConfigCopyWithImpl<$Res, _$ModelConfigImpl>
    implements _$$ModelConfigImplCopyWith<$Res> {
  __$$ModelConfigImplCopyWithImpl(
    _$ModelConfigImpl _value,
    $Res Function(_$ModelConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModelConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? modelId = null,
    Object? displayName = null,
    Object? type = null,
    Object? inputModalities = null,
    Object? outputModalities = null,
    Object? abilities = null,
    Object? contextLength = freezed,
    Object? providerId = freezed,
  }) {
    return _then(
      _$ModelConfigImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        modelId: null == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ModelType,
        inputModalities: null == inputModalities
            ? _value._inputModalities
            : inputModalities // ignore: cast_nullable_to_non_nullable
                  as List<Modality>,
        outputModalities: null == outputModalities
            ? _value._outputModalities
            : outputModalities // ignore: cast_nullable_to_non_nullable
                  as List<Modality>,
        abilities: null == abilities
            ? _value._abilities
            : abilities // ignore: cast_nullable_to_non_nullable
                  as List<ModelAbility>,
        contextLength: freezed == contextLength
            ? _value.contextLength
            : contextLength // ignore: cast_nullable_to_non_nullable
                  as int?,
        providerId: freezed == providerId
            ? _value.providerId
            : providerId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModelConfigImpl implements _ModelConfig {
  const _$ModelConfigImpl({
    required this.id,
    required this.modelId,
    required this.displayName,
    this.type = ModelType.chat,
    final List<Modality> inputModalities = const [Modality.text],
    final List<Modality> outputModalities = const [Modality.text],
    final List<ModelAbility> abilities = const [],
    this.contextLength,
    this.providerId,
  }) : _inputModalities = inputModalities,
       _outputModalities = outputModalities,
       _abilities = abilities;

  factory _$ModelConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModelConfigImplFromJson(json);

  @override
  final String id;
  @override
  final String modelId;
  @override
  final String displayName;
  @override
  @JsonKey()
  final ModelType type;
  final List<Modality> _inputModalities;
  @override
  @JsonKey()
  List<Modality> get inputModalities {
    if (_inputModalities is EqualUnmodifiableListView) return _inputModalities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inputModalities);
  }

  final List<Modality> _outputModalities;
  @override
  @JsonKey()
  List<Modality> get outputModalities {
    if (_outputModalities is EqualUnmodifiableListView)
      return _outputModalities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_outputModalities);
  }

  final List<ModelAbility> _abilities;
  @override
  @JsonKey()
  List<ModelAbility> get abilities {
    if (_abilities is EqualUnmodifiableListView) return _abilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_abilities);
  }

  @override
  final int? contextLength;
  @override
  final String? providerId;

  @override
  String toString() {
    return 'ModelConfig(id: $id, modelId: $modelId, displayName: $displayName, type: $type, inputModalities: $inputModalities, outputModalities: $outputModalities, abilities: $abilities, contextLength: $contextLength, providerId: $providerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModelConfigImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(
              other._inputModalities,
              _inputModalities,
            ) &&
            const DeepCollectionEquality().equals(
              other._outputModalities,
              _outputModalities,
            ) &&
            const DeepCollectionEquality().equals(
              other._abilities,
              _abilities,
            ) &&
            (identical(other.contextLength, contextLength) ||
                other.contextLength == contextLength) &&
            (identical(other.providerId, providerId) ||
                other.providerId == providerId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    modelId,
    displayName,
    type,
    const DeepCollectionEquality().hash(_inputModalities),
    const DeepCollectionEquality().hash(_outputModalities),
    const DeepCollectionEquality().hash(_abilities),
    contextLength,
    providerId,
  );

  /// Create a copy of ModelConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModelConfigImplCopyWith<_$ModelConfigImpl> get copyWith =>
      __$$ModelConfigImplCopyWithImpl<_$ModelConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModelConfigImplToJson(this);
  }
}

abstract class _ModelConfig implements ModelConfig {
  const factory _ModelConfig({
    required final String id,
    required final String modelId,
    required final String displayName,
    final ModelType type,
    final List<Modality> inputModalities,
    final List<Modality> outputModalities,
    final List<ModelAbility> abilities,
    final int? contextLength,
    final String? providerId,
  }) = _$ModelConfigImpl;

  factory _ModelConfig.fromJson(Map<String, dynamic> json) =
      _$ModelConfigImpl.fromJson;

  @override
  String get id;
  @override
  String get modelId;
  @override
  String get displayName;
  @override
  ModelType get type;
  @override
  List<Modality> get inputModalities;
  @override
  List<Modality> get outputModalities;
  @override
  List<ModelAbility> get abilities;
  @override
  int? get contextLength;
  @override
  String? get providerId;

  /// Create a copy of ModelConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModelConfigImplCopyWith<_$ModelConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
