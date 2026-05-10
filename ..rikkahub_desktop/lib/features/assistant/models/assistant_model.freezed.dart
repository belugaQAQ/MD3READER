// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assistant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CustomHeader _$CustomHeaderFromJson(Map<String, dynamic> json) {
  return _CustomHeader.fromJson(json);
}

/// @nodoc
mixin _$CustomHeader {
  String get key => throw _privateConstructorUsedError;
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
  $Res call({String key, String value});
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
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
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
  $Res call({String key, String value});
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
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _$CustomHeaderImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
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
  const _$CustomHeaderImpl({required this.key, required this.value});

  factory _$CustomHeaderImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomHeaderImplFromJson(json);

  @override
  final String key;
  @override
  final String value;

  @override
  String toString() {
    return 'CustomHeader(key: $key, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomHeaderImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, value);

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
    required final String key,
    required final String value,
  }) = _$CustomHeaderImpl;

  factory _CustomHeader.fromJson(Map<String, dynamic> json) =
      _$CustomHeaderImpl.fromJson;

  @override
  String get key;
  @override
  String get value;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomHeaderImplCopyWith<_$CustomHeaderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomBody _$CustomBodyFromJson(Map<String, dynamic> json) {
  return _CustomBody.fromJson(json);
}

/// @nodoc
mixin _$CustomBody {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;

  /// Serializes this CustomBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomBodyCopyWith<CustomBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomBodyCopyWith<$Res> {
  factory $CustomBodyCopyWith(
    CustomBody value,
    $Res Function(CustomBody) then,
  ) = _$CustomBodyCopyWithImpl<$Res, CustomBody>;
  @useResult
  $Res call({String key, String value});
}

/// @nodoc
class _$CustomBodyCopyWithImpl<$Res, $Val extends CustomBody>
    implements $CustomBodyCopyWith<$Res> {
  _$CustomBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CustomBodyImplCopyWith<$Res>
    implements $CustomBodyCopyWith<$Res> {
  factory _$$CustomBodyImplCopyWith(
    _$CustomBodyImpl value,
    $Res Function(_$CustomBodyImpl) then,
  ) = __$$CustomBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value});
}

/// @nodoc
class __$$CustomBodyImplCopyWithImpl<$Res>
    extends _$CustomBodyCopyWithImpl<$Res, _$CustomBodyImpl>
    implements _$$CustomBodyImplCopyWith<$Res> {
  __$$CustomBodyImplCopyWithImpl(
    _$CustomBodyImpl _value,
    $Res Function(_$CustomBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _$CustomBodyImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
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
class _$CustomBodyImpl implements _CustomBody {
  const _$CustomBodyImpl({required this.key, required this.value});

  factory _$CustomBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomBodyImplFromJson(json);

  @override
  final String key;
  @override
  final String value;

  @override
  String toString() {
    return 'CustomBody(key: $key, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomBodyImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, value);

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomBodyImplCopyWith<_$CustomBodyImpl> get copyWith =>
      __$$CustomBodyImplCopyWithImpl<_$CustomBodyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomBodyImplToJson(this);
  }
}

abstract class _CustomBody implements CustomBody {
  const factory _CustomBody({
    required final String key,
    required final String value,
  }) = _$CustomBodyImpl;

  factory _CustomBody.fromJson(Map<String, dynamic> json) =
      _$CustomBodyImpl.fromJson;

  @override
  String get key;
  @override
  String get value;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomBodyImplCopyWith<_$CustomBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalToolOption _$LocalToolOptionFromJson(Map<String, dynamic> json) {
  return _LocalToolOption.fromJson(json);
}

/// @nodoc
mixin _$LocalToolOption {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this LocalToolOption to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalToolOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalToolOptionCopyWith<LocalToolOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalToolOptionCopyWith<$Res> {
  factory $LocalToolOptionCopyWith(
    LocalToolOption value,
    $Res Function(LocalToolOption) then,
  ) = _$LocalToolOptionCopyWithImpl<$Res, LocalToolOption>;
  @useResult
  $Res call({String id, String name, bool enabled, String? description});
}

/// @nodoc
class _$LocalToolOptionCopyWithImpl<$Res, $Val extends LocalToolOption>
    implements $LocalToolOptionCopyWith<$Res> {
  _$LocalToolOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalToolOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? description = freezed,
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
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocalToolOptionImplCopyWith<$Res>
    implements $LocalToolOptionCopyWith<$Res> {
  factory _$$LocalToolOptionImplCopyWith(
    _$LocalToolOptionImpl value,
    $Res Function(_$LocalToolOptionImpl) then,
  ) = __$$LocalToolOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, bool enabled, String? description});
}

/// @nodoc
class __$$LocalToolOptionImplCopyWithImpl<$Res>
    extends _$LocalToolOptionCopyWithImpl<$Res, _$LocalToolOptionImpl>
    implements _$$LocalToolOptionImplCopyWith<$Res> {
  __$$LocalToolOptionImplCopyWithImpl(
    _$LocalToolOptionImpl _value,
    $Res Function(_$LocalToolOptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocalToolOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? description = freezed,
  }) {
    return _then(
      _$LocalToolOptionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalToolOptionImpl implements _LocalToolOption {
  const _$LocalToolOptionImpl({
    required this.id,
    required this.name,
    this.enabled = true,
    this.description,
  });

  factory _$LocalToolOptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalToolOptionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final bool enabled;
  @override
  final String? description;

  @override
  String toString() {
    return 'LocalToolOption(id: $id, name: $name, enabled: $enabled, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalToolOptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, enabled, description);

  /// Create a copy of LocalToolOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalToolOptionImplCopyWith<_$LocalToolOptionImpl> get copyWith =>
      __$$LocalToolOptionImplCopyWithImpl<_$LocalToolOptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalToolOptionImplToJson(this);
  }
}

abstract class _LocalToolOption implements LocalToolOption {
  const factory _LocalToolOption({
    required final String id,
    required final String name,
    final bool enabled,
    final String? description,
  }) = _$LocalToolOptionImpl;

  factory _LocalToolOption.fromJson(Map<String, dynamic> json) =
      _$LocalToolOptionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  bool get enabled;
  @override
  String? get description;

  /// Create a copy of LocalToolOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalToolOptionImplCopyWith<_$LocalToolOptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssistantRegex _$AssistantRegexFromJson(Map<String, dynamic> json) {
  return _AssistantRegex.fromJson(json);
}

/// @nodoc
mixin _$AssistantRegex {
  String get id => throw _privateConstructorUsedError;
  String get pattern => throw _privateConstructorUsedError;
  String get replacement => throw _privateConstructorUsedError;
  bool get isGlobal => throw _privateConstructorUsedError;
  bool get caseSensitive => throw _privateConstructorUsedError;
  int? get priority => throw _privateConstructorUsedError;

  /// Serializes this AssistantRegex to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssistantRegexCopyWith<AssistantRegex> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssistantRegexCopyWith<$Res> {
  factory $AssistantRegexCopyWith(
    AssistantRegex value,
    $Res Function(AssistantRegex) then,
  ) = _$AssistantRegexCopyWithImpl<$Res, AssistantRegex>;
  @useResult
  $Res call({
    String id,
    String pattern,
    String replacement,
    bool isGlobal,
    bool caseSensitive,
    int? priority,
  });
}

/// @nodoc
class _$AssistantRegexCopyWithImpl<$Res, $Val extends AssistantRegex>
    implements $AssistantRegexCopyWith<$Res> {
  _$AssistantRegexCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? pattern = null,
    Object? replacement = null,
    Object? isGlobal = null,
    Object? caseSensitive = null,
    Object? priority = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            pattern: null == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as String,
            replacement: null == replacement
                ? _value.replacement
                : replacement // ignore: cast_nullable_to_non_nullable
                      as String,
            isGlobal: null == isGlobal
                ? _value.isGlobal
                : isGlobal // ignore: cast_nullable_to_non_nullable
                      as bool,
            caseSensitive: null == caseSensitive
                ? _value.caseSensitive
                : caseSensitive // ignore: cast_nullable_to_non_nullable
                      as bool,
            priority: freezed == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssistantRegexImplCopyWith<$Res>
    implements $AssistantRegexCopyWith<$Res> {
  factory _$$AssistantRegexImplCopyWith(
    _$AssistantRegexImpl value,
    $Res Function(_$AssistantRegexImpl) then,
  ) = __$$AssistantRegexImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String pattern,
    String replacement,
    bool isGlobal,
    bool caseSensitive,
    int? priority,
  });
}

/// @nodoc
class __$$AssistantRegexImplCopyWithImpl<$Res>
    extends _$AssistantRegexCopyWithImpl<$Res, _$AssistantRegexImpl>
    implements _$$AssistantRegexImplCopyWith<$Res> {
  __$$AssistantRegexImplCopyWithImpl(
    _$AssistantRegexImpl _value,
    $Res Function(_$AssistantRegexImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? pattern = null,
    Object? replacement = null,
    Object? isGlobal = null,
    Object? caseSensitive = null,
    Object? priority = freezed,
  }) {
    return _then(
      _$AssistantRegexImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        pattern: null == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as String,
        replacement: null == replacement
            ? _value.replacement
            : replacement // ignore: cast_nullable_to_non_nullable
                  as String,
        isGlobal: null == isGlobal
            ? _value.isGlobal
            : isGlobal // ignore: cast_nullable_to_non_nullable
                  as bool,
        caseSensitive: null == caseSensitive
            ? _value.caseSensitive
            : caseSensitive // ignore: cast_nullable_to_non_nullable
                  as bool,
        priority: freezed == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssistantRegexImpl implements _AssistantRegex {
  const _$AssistantRegexImpl({
    required this.id,
    required this.pattern,
    required this.replacement,
    this.isGlobal = false,
    this.caseSensitive = false,
    this.priority,
  });

  factory _$AssistantRegexImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssistantRegexImplFromJson(json);

  @override
  final String id;
  @override
  final String pattern;
  @override
  final String replacement;
  @override
  @JsonKey()
  final bool isGlobal;
  @override
  @JsonKey()
  final bool caseSensitive;
  @override
  final int? priority;

  @override
  String toString() {
    return 'AssistantRegex(id: $id, pattern: $pattern, replacement: $replacement, isGlobal: $isGlobal, caseSensitive: $caseSensitive, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssistantRegexImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.replacement, replacement) ||
                other.replacement == replacement) &&
            (identical(other.isGlobal, isGlobal) ||
                other.isGlobal == isGlobal) &&
            (identical(other.caseSensitive, caseSensitive) ||
                other.caseSensitive == caseSensitive) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    pattern,
    replacement,
    isGlobal,
    caseSensitive,
    priority,
  );

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssistantRegexImplCopyWith<_$AssistantRegexImpl> get copyWith =>
      __$$AssistantRegexImplCopyWithImpl<_$AssistantRegexImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssistantRegexImplToJson(this);
  }
}

abstract class _AssistantRegex implements AssistantRegex {
  const factory _AssistantRegex({
    required final String id,
    required final String pattern,
    required final String replacement,
    final bool isGlobal,
    final bool caseSensitive,
    final int? priority,
  }) = _$AssistantRegexImpl;

  factory _AssistantRegex.fromJson(Map<String, dynamic> json) =
      _$AssistantRegexImpl.fromJson;

  @override
  String get id;
  @override
  String get pattern;
  @override
  String get replacement;
  @override
  bool get isGlobal;
  @override
  bool get caseSensitive;
  @override
  int? get priority;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssistantRegexImplCopyWith<_$AssistantRegexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssistantModel _$AssistantModelFromJson(Map<String, dynamic> json) {
  return _AssistantModel.fromJson(json);
}

/// @nodoc
mixin _$AssistantModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get chatModelId => throw _privateConstructorUsedError;
  String get systemPrompt => throw _privateConstructorUsedError;
  double get temperature => throw _privateConstructorUsedError;
  double get topP => throw _privateConstructorUsedError;
  int get contextMessageSize => throw _privateConstructorUsedError;
  bool get streamOutput => throw _privateConstructorUsedError;
  bool get enableMemory => throw _privateConstructorUsedError;
  bool get useGlobalMemory => throw _privateConstructorUsedError;
  int? get thinkingBudget => throw _privateConstructorUsedError;
  int? get maxTokens => throw _privateConstructorUsedError;
  List<CustomHeader> get customHeaders => throw _privateConstructorUsedError;
  List<CustomBody> get customBodies => throw _privateConstructorUsedError;
  Set<String> get mcpServers => throw _privateConstructorUsedError;
  List<LocalToolOption> get localTools => throw _privateConstructorUsedError;
  List<String> get modeInjectionIds => throw _privateConstructorUsedError;
  List<String> get lorebookIds => throw _privateConstructorUsedError;
  Set<String> get enabledSkills => throw _privateConstructorUsedError;
  List<UIMessage> get presetMessages => throw _privateConstructorUsedError;
  List<AssistantRegex> get regexes => throw _privateConstructorUsedError;
  List<String> get quickReplies => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AssistantModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssistantModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssistantModelCopyWith<AssistantModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssistantModelCopyWith<$Res> {
  factory $AssistantModelCopyWith(
    AssistantModel value,
    $Res Function(AssistantModel) then,
  ) = _$AssistantModelCopyWithImpl<$Res, AssistantModel>;
  @useResult
  $Res call({
    String id,
    String name,
    String? avatar,
    String? description,
    String? chatModelId,
    String systemPrompt,
    double temperature,
    double topP,
    int contextMessageSize,
    bool streamOutput,
    bool enableMemory,
    bool useGlobalMemory,
    int? thinkingBudget,
    int? maxTokens,
    List<CustomHeader> customHeaders,
    List<CustomBody> customBodies,
    Set<String> mcpServers,
    List<LocalToolOption> localTools,
    List<String> modeInjectionIds,
    List<String> lorebookIds,
    Set<String> enabledSkills,
    List<UIMessage> presetMessages,
    List<AssistantRegex> regexes,
    List<String> quickReplies,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$AssistantModelCopyWithImpl<$Res, $Val extends AssistantModel>
    implements $AssistantModelCopyWith<$Res> {
  _$AssistantModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssistantModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? avatar = freezed,
    Object? description = freezed,
    Object? chatModelId = freezed,
    Object? systemPrompt = null,
    Object? temperature = null,
    Object? topP = null,
    Object? contextMessageSize = null,
    Object? streamOutput = null,
    Object? enableMemory = null,
    Object? useGlobalMemory = null,
    Object? thinkingBudget = freezed,
    Object? maxTokens = freezed,
    Object? customHeaders = null,
    Object? customBodies = null,
    Object? mcpServers = null,
    Object? localTools = null,
    Object? modeInjectionIds = null,
    Object? lorebookIds = null,
    Object? enabledSkills = null,
    Object? presetMessages = null,
    Object? regexes = null,
    Object? quickReplies = null,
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
            avatar: freezed == avatar
                ? _value.avatar
                : avatar // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            chatModelId: freezed == chatModelId
                ? _value.chatModelId
                : chatModelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            systemPrompt: null == systemPrompt
                ? _value.systemPrompt
                : systemPrompt // ignore: cast_nullable_to_non_nullable
                      as String,
            temperature: null == temperature
                ? _value.temperature
                : temperature // ignore: cast_nullable_to_non_nullable
                      as double,
            topP: null == topP
                ? _value.topP
                : topP // ignore: cast_nullable_to_non_nullable
                      as double,
            contextMessageSize: null == contextMessageSize
                ? _value.contextMessageSize
                : contextMessageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            streamOutput: null == streamOutput
                ? _value.streamOutput
                : streamOutput // ignore: cast_nullable_to_non_nullable
                      as bool,
            enableMemory: null == enableMemory
                ? _value.enableMemory
                : enableMemory // ignore: cast_nullable_to_non_nullable
                      as bool,
            useGlobalMemory: null == useGlobalMemory
                ? _value.useGlobalMemory
                : useGlobalMemory // ignore: cast_nullable_to_non_nullable
                      as bool,
            thinkingBudget: freezed == thinkingBudget
                ? _value.thinkingBudget
                : thinkingBudget // ignore: cast_nullable_to_non_nullable
                      as int?,
            maxTokens: freezed == maxTokens
                ? _value.maxTokens
                : maxTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            customHeaders: null == customHeaders
                ? _value.customHeaders
                : customHeaders // ignore: cast_nullable_to_non_nullable
                      as List<CustomHeader>,
            customBodies: null == customBodies
                ? _value.customBodies
                : customBodies // ignore: cast_nullable_to_non_nullable
                      as List<CustomBody>,
            mcpServers: null == mcpServers
                ? _value.mcpServers
                : mcpServers // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            localTools: null == localTools
                ? _value.localTools
                : localTools // ignore: cast_nullable_to_non_nullable
                      as List<LocalToolOption>,
            modeInjectionIds: null == modeInjectionIds
                ? _value.modeInjectionIds
                : modeInjectionIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            lorebookIds: null == lorebookIds
                ? _value.lorebookIds
                : lorebookIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            enabledSkills: null == enabledSkills
                ? _value.enabledSkills
                : enabledSkills // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            presetMessages: null == presetMessages
                ? _value.presetMessages
                : presetMessages // ignore: cast_nullable_to_non_nullable
                      as List<UIMessage>,
            regexes: null == regexes
                ? _value.regexes
                : regexes // ignore: cast_nullable_to_non_nullable
                      as List<AssistantRegex>,
            quickReplies: null == quickReplies
                ? _value.quickReplies
                : quickReplies // ignore: cast_nullable_to_non_nullable
                      as List<String>,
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
abstract class _$$AssistantModelImplCopyWith<$Res>
    implements $AssistantModelCopyWith<$Res> {
  factory _$$AssistantModelImplCopyWith(
    _$AssistantModelImpl value,
    $Res Function(_$AssistantModelImpl) then,
  ) = __$$AssistantModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? avatar,
    String? description,
    String? chatModelId,
    String systemPrompt,
    double temperature,
    double topP,
    int contextMessageSize,
    bool streamOutput,
    bool enableMemory,
    bool useGlobalMemory,
    int? thinkingBudget,
    int? maxTokens,
    List<CustomHeader> customHeaders,
    List<CustomBody> customBodies,
    Set<String> mcpServers,
    List<LocalToolOption> localTools,
    List<String> modeInjectionIds,
    List<String> lorebookIds,
    Set<String> enabledSkills,
    List<UIMessage> presetMessages,
    List<AssistantRegex> regexes,
    List<String> quickReplies,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$AssistantModelImplCopyWithImpl<$Res>
    extends _$AssistantModelCopyWithImpl<$Res, _$AssistantModelImpl>
    implements _$$AssistantModelImplCopyWith<$Res> {
  __$$AssistantModelImplCopyWithImpl(
    _$AssistantModelImpl _value,
    $Res Function(_$AssistantModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssistantModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? avatar = freezed,
    Object? description = freezed,
    Object? chatModelId = freezed,
    Object? systemPrompt = null,
    Object? temperature = null,
    Object? topP = null,
    Object? contextMessageSize = null,
    Object? streamOutput = null,
    Object? enableMemory = null,
    Object? useGlobalMemory = null,
    Object? thinkingBudget = freezed,
    Object? maxTokens = freezed,
    Object? customHeaders = null,
    Object? customBodies = null,
    Object? mcpServers = null,
    Object? localTools = null,
    Object? modeInjectionIds = null,
    Object? lorebookIds = null,
    Object? enabledSkills = null,
    Object? presetMessages = null,
    Object? regexes = null,
    Object? quickReplies = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AssistantModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        avatar: freezed == avatar
            ? _value.avatar
            : avatar // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        chatModelId: freezed == chatModelId
            ? _value.chatModelId
            : chatModelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        systemPrompt: null == systemPrompt
            ? _value.systemPrompt
            : systemPrompt // ignore: cast_nullable_to_non_nullable
                  as String,
        temperature: null == temperature
            ? _value.temperature
            : temperature // ignore: cast_nullable_to_non_nullable
                  as double,
        topP: null == topP
            ? _value.topP
            : topP // ignore: cast_nullable_to_non_nullable
                  as double,
        contextMessageSize: null == contextMessageSize
            ? _value.contextMessageSize
            : contextMessageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        streamOutput: null == streamOutput
            ? _value.streamOutput
            : streamOutput // ignore: cast_nullable_to_non_nullable
                  as bool,
        enableMemory: null == enableMemory
            ? _value.enableMemory
            : enableMemory // ignore: cast_nullable_to_non_nullable
                  as bool,
        useGlobalMemory: null == useGlobalMemory
            ? _value.useGlobalMemory
            : useGlobalMemory // ignore: cast_nullable_to_non_nullable
                  as bool,
        thinkingBudget: freezed == thinkingBudget
            ? _value.thinkingBudget
            : thinkingBudget // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxTokens: freezed == maxTokens
            ? _value.maxTokens
            : maxTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        customHeaders: null == customHeaders
            ? _value._customHeaders
            : customHeaders // ignore: cast_nullable_to_non_nullable
                  as List<CustomHeader>,
        customBodies: null == customBodies
            ? _value._customBodies
            : customBodies // ignore: cast_nullable_to_non_nullable
                  as List<CustomBody>,
        mcpServers: null == mcpServers
            ? _value._mcpServers
            : mcpServers // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        localTools: null == localTools
            ? _value._localTools
            : localTools // ignore: cast_nullable_to_non_nullable
                  as List<LocalToolOption>,
        modeInjectionIds: null == modeInjectionIds
            ? _value._modeInjectionIds
            : modeInjectionIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        lorebookIds: null == lorebookIds
            ? _value._lorebookIds
            : lorebookIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        enabledSkills: null == enabledSkills
            ? _value._enabledSkills
            : enabledSkills // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        presetMessages: null == presetMessages
            ? _value._presetMessages
            : presetMessages // ignore: cast_nullable_to_non_nullable
                  as List<UIMessage>,
        regexes: null == regexes
            ? _value._regexes
            : regexes // ignore: cast_nullable_to_non_nullable
                  as List<AssistantRegex>,
        quickReplies: null == quickReplies
            ? _value._quickReplies
            : quickReplies // ignore: cast_nullable_to_non_nullable
                  as List<String>,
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
class _$AssistantModelImpl implements _AssistantModel {
  const _$AssistantModelImpl({
    required this.id,
    required this.name,
    this.avatar,
    this.description,
    this.chatModelId,
    this.systemPrompt = '',
    this.temperature = 0.7,
    this.topP = 1.0,
    this.contextMessageSize = 20,
    this.streamOutput = true,
    this.enableMemory = false,
    this.useGlobalMemory = false,
    this.thinkingBudget,
    this.maxTokens,
    final List<CustomHeader> customHeaders = const [],
    final List<CustomBody> customBodies = const [],
    final Set<String> mcpServers = const {},
    final List<LocalToolOption> localTools = const [],
    final List<String> modeInjectionIds = const [],
    final List<String> lorebookIds = const [],
    final Set<String> enabledSkills = const {},
    final List<UIMessage> presetMessages = const [],
    final List<AssistantRegex> regexes = const [],
    final List<String> quickReplies = const [],
    this.createdAt,
    this.updatedAt,
  }) : _customHeaders = customHeaders,
       _customBodies = customBodies,
       _mcpServers = mcpServers,
       _localTools = localTools,
       _modeInjectionIds = modeInjectionIds,
       _lorebookIds = lorebookIds,
       _enabledSkills = enabledSkills,
       _presetMessages = presetMessages,
       _regexes = regexes,
       _quickReplies = quickReplies;

  factory _$AssistantModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssistantModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? avatar;
  @override
  final String? description;
  @override
  final String? chatModelId;
  @override
  @JsonKey()
  final String systemPrompt;
  @override
  @JsonKey()
  final double temperature;
  @override
  @JsonKey()
  final double topP;
  @override
  @JsonKey()
  final int contextMessageSize;
  @override
  @JsonKey()
  final bool streamOutput;
  @override
  @JsonKey()
  final bool enableMemory;
  @override
  @JsonKey()
  final bool useGlobalMemory;
  @override
  final int? thinkingBudget;
  @override
  final int? maxTokens;
  final List<CustomHeader> _customHeaders;
  @override
  @JsonKey()
  List<CustomHeader> get customHeaders {
    if (_customHeaders is EqualUnmodifiableListView) return _customHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customHeaders);
  }

  final List<CustomBody> _customBodies;
  @override
  @JsonKey()
  List<CustomBody> get customBodies {
    if (_customBodies is EqualUnmodifiableListView) return _customBodies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customBodies);
  }

  final Set<String> _mcpServers;
  @override
  @JsonKey()
  Set<String> get mcpServers {
    if (_mcpServers is EqualUnmodifiableSetView) return _mcpServers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_mcpServers);
  }

  final List<LocalToolOption> _localTools;
  @override
  @JsonKey()
  List<LocalToolOption> get localTools {
    if (_localTools is EqualUnmodifiableListView) return _localTools;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_localTools);
  }

  final List<String> _modeInjectionIds;
  @override
  @JsonKey()
  List<String> get modeInjectionIds {
    if (_modeInjectionIds is EqualUnmodifiableListView)
      return _modeInjectionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modeInjectionIds);
  }

  final List<String> _lorebookIds;
  @override
  @JsonKey()
  List<String> get lorebookIds {
    if (_lorebookIds is EqualUnmodifiableListView) return _lorebookIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lorebookIds);
  }

  final Set<String> _enabledSkills;
  @override
  @JsonKey()
  Set<String> get enabledSkills {
    if (_enabledSkills is EqualUnmodifiableSetView) return _enabledSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_enabledSkills);
  }

  final List<UIMessage> _presetMessages;
  @override
  @JsonKey()
  List<UIMessage> get presetMessages {
    if (_presetMessages is EqualUnmodifiableListView) return _presetMessages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_presetMessages);
  }

  final List<AssistantRegex> _regexes;
  @override
  @JsonKey()
  List<AssistantRegex> get regexes {
    if (_regexes is EqualUnmodifiableListView) return _regexes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_regexes);
  }

  final List<String> _quickReplies;
  @override
  @JsonKey()
  List<String> get quickReplies {
    if (_quickReplies is EqualUnmodifiableListView) return _quickReplies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quickReplies);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AssistantModel(id: $id, name: $name, avatar: $avatar, description: $description, chatModelId: $chatModelId, systemPrompt: $systemPrompt, temperature: $temperature, topP: $topP, contextMessageSize: $contextMessageSize, streamOutput: $streamOutput, enableMemory: $enableMemory, useGlobalMemory: $useGlobalMemory, thinkingBudget: $thinkingBudget, maxTokens: $maxTokens, customHeaders: $customHeaders, customBodies: $customBodies, mcpServers: $mcpServers, localTools: $localTools, modeInjectionIds: $modeInjectionIds, lorebookIds: $lorebookIds, enabledSkills: $enabledSkills, presetMessages: $presetMessages, regexes: $regexes, quickReplies: $quickReplies, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssistantModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.chatModelId, chatModelId) ||
                other.chatModelId == chatModelId) &&
            (identical(other.systemPrompt, systemPrompt) ||
                other.systemPrompt == systemPrompt) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.topP, topP) || other.topP == topP) &&
            (identical(other.contextMessageSize, contextMessageSize) ||
                other.contextMessageSize == contextMessageSize) &&
            (identical(other.streamOutput, streamOutput) ||
                other.streamOutput == streamOutput) &&
            (identical(other.enableMemory, enableMemory) ||
                other.enableMemory == enableMemory) &&
            (identical(other.useGlobalMemory, useGlobalMemory) ||
                other.useGlobalMemory == useGlobalMemory) &&
            (identical(other.thinkingBudget, thinkingBudget) ||
                other.thinkingBudget == thinkingBudget) &&
            (identical(other.maxTokens, maxTokens) ||
                other.maxTokens == maxTokens) &&
            const DeepCollectionEquality().equals(
              other._customHeaders,
              _customHeaders,
            ) &&
            const DeepCollectionEquality().equals(
              other._customBodies,
              _customBodies,
            ) &&
            const DeepCollectionEquality().equals(
              other._mcpServers,
              _mcpServers,
            ) &&
            const DeepCollectionEquality().equals(
              other._localTools,
              _localTools,
            ) &&
            const DeepCollectionEquality().equals(
              other._modeInjectionIds,
              _modeInjectionIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._lorebookIds,
              _lorebookIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._enabledSkills,
              _enabledSkills,
            ) &&
            const DeepCollectionEquality().equals(
              other._presetMessages,
              _presetMessages,
            ) &&
            const DeepCollectionEquality().equals(other._regexes, _regexes) &&
            const DeepCollectionEquality().equals(
              other._quickReplies,
              _quickReplies,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    avatar,
    description,
    chatModelId,
    systemPrompt,
    temperature,
    topP,
    contextMessageSize,
    streamOutput,
    enableMemory,
    useGlobalMemory,
    thinkingBudget,
    maxTokens,
    const DeepCollectionEquality().hash(_customHeaders),
    const DeepCollectionEquality().hash(_customBodies),
    const DeepCollectionEquality().hash(_mcpServers),
    const DeepCollectionEquality().hash(_localTools),
    const DeepCollectionEquality().hash(_modeInjectionIds),
    const DeepCollectionEquality().hash(_lorebookIds),
    const DeepCollectionEquality().hash(_enabledSkills),
    const DeepCollectionEquality().hash(_presetMessages),
    const DeepCollectionEquality().hash(_regexes),
    const DeepCollectionEquality().hash(_quickReplies),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of AssistantModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssistantModelImplCopyWith<_$AssistantModelImpl> get copyWith =>
      __$$AssistantModelImplCopyWithImpl<_$AssistantModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssistantModelImplToJson(this);
  }
}

abstract class _AssistantModel implements AssistantModel {
  const factory _AssistantModel({
    required final String id,
    required final String name,
    final String? avatar,
    final String? description,
    final String? chatModelId,
    final String systemPrompt,
    final double temperature,
    final double topP,
    final int contextMessageSize,
    final bool streamOutput,
    final bool enableMemory,
    final bool useGlobalMemory,
    final int? thinkingBudget,
    final int? maxTokens,
    final List<CustomHeader> customHeaders,
    final List<CustomBody> customBodies,
    final Set<String> mcpServers,
    final List<LocalToolOption> localTools,
    final List<String> modeInjectionIds,
    final List<String> lorebookIds,
    final Set<String> enabledSkills,
    final List<UIMessage> presetMessages,
    final List<AssistantRegex> regexes,
    final List<String> quickReplies,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$AssistantModelImpl;

  factory _AssistantModel.fromJson(Map<String, dynamic> json) =
      _$AssistantModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get avatar;
  @override
  String? get description;
  @override
  String? get chatModelId;
  @override
  String get systemPrompt;
  @override
  double get temperature;
  @override
  double get topP;
  @override
  int get contextMessageSize;
  @override
  bool get streamOutput;
  @override
  bool get enableMemory;
  @override
  bool get useGlobalMemory;
  @override
  int? get thinkingBudget;
  @override
  int? get maxTokens;
  @override
  List<CustomHeader> get customHeaders;
  @override
  List<CustomBody> get customBodies;
  @override
  Set<String> get mcpServers;
  @override
  List<LocalToolOption> get localTools;
  @override
  List<String> get modeInjectionIds;
  @override
  List<String> get lorebookIds;
  @override
  Set<String> get enabledSkills;
  @override
  List<UIMessage> get presetMessages;
  @override
  List<AssistantRegex> get regexes;
  @override
  List<String> get quickReplies;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of AssistantModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssistantModelImplCopyWith<_$AssistantModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
