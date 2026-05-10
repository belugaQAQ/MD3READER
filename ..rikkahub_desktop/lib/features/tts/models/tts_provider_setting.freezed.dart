// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tts_provider_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TtsProviderSetting _$TtsProviderSettingFromJson(Map<String, dynamic> json) {
  return _TtsProviderSetting.fromJson(json);
}

/// @nodoc
mixin _$TtsProviderSetting {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  TtsProviderType get providerType => throw _privateConstructorUsedError;
  String get apiKey => throw _privateConstructorUsedError;
  String get apiUrl => throw _privateConstructorUsedError;
  String get defaultVoice => throw _privateConstructorUsedError;
  String get format => throw _privateConstructorUsedError;
  double get speed => throw _privateConstructorUsedError;
  bool get isEnabled => throw _privateConstructorUsedError;
  Map<String, dynamic>? get extraParams => throw _privateConstructorUsedError;

  /// Serializes this TtsProviderSetting to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TtsProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TtsProviderSettingCopyWith<TtsProviderSetting> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TtsProviderSettingCopyWith<$Res> {
  factory $TtsProviderSettingCopyWith(
    TtsProviderSetting value,
    $Res Function(TtsProviderSetting) then,
  ) = _$TtsProviderSettingCopyWithImpl<$Res, TtsProviderSetting>;
  @useResult
  $Res call({
    String id,
    String name,
    TtsProviderType providerType,
    String apiKey,
    String apiUrl,
    String defaultVoice,
    String format,
    double speed,
    bool isEnabled,
    Map<String, dynamic>? extraParams,
  });
}

/// @nodoc
class _$TtsProviderSettingCopyWithImpl<$Res, $Val extends TtsProviderSetting>
    implements $TtsProviderSettingCopyWith<$Res> {
  _$TtsProviderSettingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TtsProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? providerType = null,
    Object? apiKey = null,
    Object? apiUrl = null,
    Object? defaultVoice = null,
    Object? format = null,
    Object? speed = null,
    Object? isEnabled = null,
    Object? extraParams = freezed,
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
            providerType: null == providerType
                ? _value.providerType
                : providerType // ignore: cast_nullable_to_non_nullable
                      as TtsProviderType,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            apiUrl: null == apiUrl
                ? _value.apiUrl
                : apiUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            defaultVoice: null == defaultVoice
                ? _value.defaultVoice
                : defaultVoice // ignore: cast_nullable_to_non_nullable
                      as String,
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String,
            speed: null == speed
                ? _value.speed
                : speed // ignore: cast_nullable_to_non_nullable
                      as double,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            extraParams: freezed == extraParams
                ? _value.extraParams
                : extraParams // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TtsProviderSettingImplCopyWith<$Res>
    implements $TtsProviderSettingCopyWith<$Res> {
  factory _$$TtsProviderSettingImplCopyWith(
    _$TtsProviderSettingImpl value,
    $Res Function(_$TtsProviderSettingImpl) then,
  ) = __$$TtsProviderSettingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    TtsProviderType providerType,
    String apiKey,
    String apiUrl,
    String defaultVoice,
    String format,
    double speed,
    bool isEnabled,
    Map<String, dynamic>? extraParams,
  });
}

/// @nodoc
class __$$TtsProviderSettingImplCopyWithImpl<$Res>
    extends _$TtsProviderSettingCopyWithImpl<$Res, _$TtsProviderSettingImpl>
    implements _$$TtsProviderSettingImplCopyWith<$Res> {
  __$$TtsProviderSettingImplCopyWithImpl(
    _$TtsProviderSettingImpl _value,
    $Res Function(_$TtsProviderSettingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TtsProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? providerType = null,
    Object? apiKey = null,
    Object? apiUrl = null,
    Object? defaultVoice = null,
    Object? format = null,
    Object? speed = null,
    Object? isEnabled = null,
    Object? extraParams = freezed,
  }) {
    return _then(
      _$TtsProviderSettingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        providerType: null == providerType
            ? _value.providerType
            : providerType // ignore: cast_nullable_to_non_nullable
                  as TtsProviderType,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        apiUrl: null == apiUrl
            ? _value.apiUrl
            : apiUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        defaultVoice: null == defaultVoice
            ? _value.defaultVoice
            : defaultVoice // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        speed: null == speed
            ? _value.speed
            : speed // ignore: cast_nullable_to_non_nullable
                  as double,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        extraParams: freezed == extraParams
            ? _value._extraParams
            : extraParams // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TtsProviderSettingImpl implements _TtsProviderSetting {
  const _$TtsProviderSettingImpl({
    required this.id,
    required this.name,
    required this.providerType,
    this.apiKey = '',
    this.apiUrl = '',
    this.defaultVoice = 'alloy',
    this.format = 'mp3',
    this.speed = 1.0,
    this.isEnabled = false,
    final Map<String, dynamic>? extraParams,
  }) : _extraParams = extraParams;

  factory _$TtsProviderSettingImpl.fromJson(Map<String, dynamic> json) =>
      _$$TtsProviderSettingImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final TtsProviderType providerType;
  @override
  @JsonKey()
  final String apiKey;
  @override
  @JsonKey()
  final String apiUrl;
  @override
  @JsonKey()
  final String defaultVoice;
  @override
  @JsonKey()
  final String format;
  @override
  @JsonKey()
  final double speed;
  @override
  @JsonKey()
  final bool isEnabled;
  final Map<String, dynamic>? _extraParams;
  @override
  Map<String, dynamic>? get extraParams {
    final value = _extraParams;
    if (value == null) return null;
    if (_extraParams is EqualUnmodifiableMapView) return _extraParams;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'TtsProviderSetting(id: $id, name: $name, providerType: $providerType, apiKey: $apiKey, apiUrl: $apiUrl, defaultVoice: $defaultVoice, format: $format, speed: $speed, isEnabled: $isEnabled, extraParams: $extraParams)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TtsProviderSettingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.providerType, providerType) ||
                other.providerType == providerType) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.apiUrl, apiUrl) || other.apiUrl == apiUrl) &&
            (identical(other.defaultVoice, defaultVoice) ||
                other.defaultVoice == defaultVoice) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            const DeepCollectionEquality().equals(
              other._extraParams,
              _extraParams,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    providerType,
    apiKey,
    apiUrl,
    defaultVoice,
    format,
    speed,
    isEnabled,
    const DeepCollectionEquality().hash(_extraParams),
  );

  /// Create a copy of TtsProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TtsProviderSettingImplCopyWith<_$TtsProviderSettingImpl> get copyWith =>
      __$$TtsProviderSettingImplCopyWithImpl<_$TtsProviderSettingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TtsProviderSettingImplToJson(this);
  }
}

abstract class _TtsProviderSetting implements TtsProviderSetting {
  const factory _TtsProviderSetting({
    required final String id,
    required final String name,
    required final TtsProviderType providerType,
    final String apiKey,
    final String apiUrl,
    final String defaultVoice,
    final String format,
    final double speed,
    final bool isEnabled,
    final Map<String, dynamic>? extraParams,
  }) = _$TtsProviderSettingImpl;

  factory _TtsProviderSetting.fromJson(Map<String, dynamic> json) =
      _$TtsProviderSettingImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  TtsProviderType get providerType;
  @override
  String get apiKey;
  @override
  String get apiUrl;
  @override
  String get defaultVoice;
  @override
  String get format;
  @override
  double get speed;
  @override
  bool get isEnabled;
  @override
  Map<String, dynamic>? get extraParams;

  /// Create a copy of TtsProviderSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TtsProviderSettingImplCopyWith<_$TtsProviderSettingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
