// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_chunk.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MessageChunk _$MessageChunkFromJson(Map<String, dynamic> json) {
  return _MessageChunk.fromJson(json);
}

/// @nodoc
mixin _$MessageChunk {
  String? get delta => throw _privateConstructorUsedError;
  List<UIMessagePart>? get parts => throw _privateConstructorUsedError;
  String? get reasoningDelta => throw _privateConstructorUsedError;
  String? get toolCallId => throw _privateConstructorUsedError;
  String? get toolCallName => throw _privateConstructorUsedError;
  Map<String, dynamic>? get toolCallInput => throw _privateConstructorUsedError;
  String? get toolCallOutput => throw _privateConstructorUsedError;
  bool get isFinished => throw _privateConstructorUsedError;
  TokenUsage? get tokenUsage => throw _privateConstructorUsedError;
  String? get modelId => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this MessageChunk to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageChunkCopyWith<MessageChunk> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageChunkCopyWith<$Res> {
  factory $MessageChunkCopyWith(
    MessageChunk value,
    $Res Function(MessageChunk) then,
  ) = _$MessageChunkCopyWithImpl<$Res, MessageChunk>;
  @useResult
  $Res call({
    String? delta,
    List<UIMessagePart>? parts,
    String? reasoningDelta,
    String? toolCallId,
    String? toolCallName,
    Map<String, dynamic>? toolCallInput,
    String? toolCallOutput,
    bool isFinished,
    TokenUsage? tokenUsage,
    String? modelId,
    String? error,
  });

  $TokenUsageCopyWith<$Res>? get tokenUsage;
}

/// @nodoc
class _$MessageChunkCopyWithImpl<$Res, $Val extends MessageChunk>
    implements $MessageChunkCopyWith<$Res> {
  _$MessageChunkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? delta = freezed,
    Object? parts = freezed,
    Object? reasoningDelta = freezed,
    Object? toolCallId = freezed,
    Object? toolCallName = freezed,
    Object? toolCallInput = freezed,
    Object? toolCallOutput = freezed,
    Object? isFinished = null,
    Object? tokenUsage = freezed,
    Object? modelId = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            delta: freezed == delta
                ? _value.delta
                : delta // ignore: cast_nullable_to_non_nullable
                      as String?,
            parts: freezed == parts
                ? _value.parts
                : parts // ignore: cast_nullable_to_non_nullable
                      as List<UIMessagePart>?,
            reasoningDelta: freezed == reasoningDelta
                ? _value.reasoningDelta
                : reasoningDelta // ignore: cast_nullable_to_non_nullable
                      as String?,
            toolCallId: freezed == toolCallId
                ? _value.toolCallId
                : toolCallId // ignore: cast_nullable_to_non_nullable
                      as String?,
            toolCallName: freezed == toolCallName
                ? _value.toolCallName
                : toolCallName // ignore: cast_nullable_to_non_nullable
                      as String?,
            toolCallInput: freezed == toolCallInput
                ? _value.toolCallInput
                : toolCallInput // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            toolCallOutput: freezed == toolCallOutput
                ? _value.toolCallOutput
                : toolCallOutput // ignore: cast_nullable_to_non_nullable
                      as String?,
            isFinished: null == isFinished
                ? _value.isFinished
                : isFinished // ignore: cast_nullable_to_non_nullable
                      as bool,
            tokenUsage: freezed == tokenUsage
                ? _value.tokenUsage
                : tokenUsage // ignore: cast_nullable_to_non_nullable
                      as TokenUsage?,
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenUsageCopyWith<$Res>? get tokenUsage {
    if (_value.tokenUsage == null) {
      return null;
    }

    return $TokenUsageCopyWith<$Res>(_value.tokenUsage!, (value) {
      return _then(_value.copyWith(tokenUsage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MessageChunkImplCopyWith<$Res>
    implements $MessageChunkCopyWith<$Res> {
  factory _$$MessageChunkImplCopyWith(
    _$MessageChunkImpl value,
    $Res Function(_$MessageChunkImpl) then,
  ) = __$$MessageChunkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? delta,
    List<UIMessagePart>? parts,
    String? reasoningDelta,
    String? toolCallId,
    String? toolCallName,
    Map<String, dynamic>? toolCallInput,
    String? toolCallOutput,
    bool isFinished,
    TokenUsage? tokenUsage,
    String? modelId,
    String? error,
  });

  @override
  $TokenUsageCopyWith<$Res>? get tokenUsage;
}

/// @nodoc
class __$$MessageChunkImplCopyWithImpl<$Res>
    extends _$MessageChunkCopyWithImpl<$Res, _$MessageChunkImpl>
    implements _$$MessageChunkImplCopyWith<$Res> {
  __$$MessageChunkImplCopyWithImpl(
    _$MessageChunkImpl _value,
    $Res Function(_$MessageChunkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? delta = freezed,
    Object? parts = freezed,
    Object? reasoningDelta = freezed,
    Object? toolCallId = freezed,
    Object? toolCallName = freezed,
    Object? toolCallInput = freezed,
    Object? toolCallOutput = freezed,
    Object? isFinished = null,
    Object? tokenUsage = freezed,
    Object? modelId = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$MessageChunkImpl(
        delta: freezed == delta
            ? _value.delta
            : delta // ignore: cast_nullable_to_non_nullable
                  as String?,
        parts: freezed == parts
            ? _value._parts
            : parts // ignore: cast_nullable_to_non_nullable
                  as List<UIMessagePart>?,
        reasoningDelta: freezed == reasoningDelta
            ? _value.reasoningDelta
            : reasoningDelta // ignore: cast_nullable_to_non_nullable
                  as String?,
        toolCallId: freezed == toolCallId
            ? _value.toolCallId
            : toolCallId // ignore: cast_nullable_to_non_nullable
                  as String?,
        toolCallName: freezed == toolCallName
            ? _value.toolCallName
            : toolCallName // ignore: cast_nullable_to_non_nullable
                  as String?,
        toolCallInput: freezed == toolCallInput
            ? _value._toolCallInput
            : toolCallInput // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        toolCallOutput: freezed == toolCallOutput
            ? _value.toolCallOutput
            : toolCallOutput // ignore: cast_nullable_to_non_nullable
                  as String?,
        isFinished: null == isFinished
            ? _value.isFinished
            : isFinished // ignore: cast_nullable_to_non_nullable
                  as bool,
        tokenUsage: freezed == tokenUsage
            ? _value.tokenUsage
            : tokenUsage // ignore: cast_nullable_to_non_nullable
                  as TokenUsage?,
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageChunkImpl implements _MessageChunk {
  const _$MessageChunkImpl({
    this.delta,
    final List<UIMessagePart>? parts,
    this.reasoningDelta,
    this.toolCallId,
    this.toolCallName,
    final Map<String, dynamic>? toolCallInput,
    this.toolCallOutput,
    this.isFinished = false,
    this.tokenUsage,
    this.modelId,
    this.error,
  }) : _parts = parts,
       _toolCallInput = toolCallInput;

  factory _$MessageChunkImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageChunkImplFromJson(json);

  @override
  final String? delta;
  final List<UIMessagePart>? _parts;
  @override
  List<UIMessagePart>? get parts {
    final value = _parts;
    if (value == null) return null;
    if (_parts is EqualUnmodifiableListView) return _parts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? reasoningDelta;
  @override
  final String? toolCallId;
  @override
  final String? toolCallName;
  final Map<String, dynamic>? _toolCallInput;
  @override
  Map<String, dynamic>? get toolCallInput {
    final value = _toolCallInput;
    if (value == null) return null;
    if (_toolCallInput is EqualUnmodifiableMapView) return _toolCallInput;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? toolCallOutput;
  @override
  @JsonKey()
  final bool isFinished;
  @override
  final TokenUsage? tokenUsage;
  @override
  final String? modelId;
  @override
  final String? error;

  @override
  String toString() {
    return 'MessageChunk(delta: $delta, parts: $parts, reasoningDelta: $reasoningDelta, toolCallId: $toolCallId, toolCallName: $toolCallName, toolCallInput: $toolCallInput, toolCallOutput: $toolCallOutput, isFinished: $isFinished, tokenUsage: $tokenUsage, modelId: $modelId, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageChunkImpl &&
            (identical(other.delta, delta) || other.delta == delta) &&
            const DeepCollectionEquality().equals(other._parts, _parts) &&
            (identical(other.reasoningDelta, reasoningDelta) ||
                other.reasoningDelta == reasoningDelta) &&
            (identical(other.toolCallId, toolCallId) ||
                other.toolCallId == toolCallId) &&
            (identical(other.toolCallName, toolCallName) ||
                other.toolCallName == toolCallName) &&
            const DeepCollectionEquality().equals(
              other._toolCallInput,
              _toolCallInput,
            ) &&
            (identical(other.toolCallOutput, toolCallOutput) ||
                other.toolCallOutput == toolCallOutput) &&
            (identical(other.isFinished, isFinished) ||
                other.isFinished == isFinished) &&
            (identical(other.tokenUsage, tokenUsage) ||
                other.tokenUsage == tokenUsage) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    delta,
    const DeepCollectionEquality().hash(_parts),
    reasoningDelta,
    toolCallId,
    toolCallName,
    const DeepCollectionEquality().hash(_toolCallInput),
    toolCallOutput,
    isFinished,
    tokenUsage,
    modelId,
    error,
  );

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageChunkImplCopyWith<_$MessageChunkImpl> get copyWith =>
      __$$MessageChunkImplCopyWithImpl<_$MessageChunkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageChunkImplToJson(this);
  }
}

abstract class _MessageChunk implements MessageChunk {
  const factory _MessageChunk({
    final String? delta,
    final List<UIMessagePart>? parts,
    final String? reasoningDelta,
    final String? toolCallId,
    final String? toolCallName,
    final Map<String, dynamic>? toolCallInput,
    final String? toolCallOutput,
    final bool isFinished,
    final TokenUsage? tokenUsage,
    final String? modelId,
    final String? error,
  }) = _$MessageChunkImpl;

  factory _MessageChunk.fromJson(Map<String, dynamic> json) =
      _$MessageChunkImpl.fromJson;

  @override
  String? get delta;
  @override
  List<UIMessagePart>? get parts;
  @override
  String? get reasoningDelta;
  @override
  String? get toolCallId;
  @override
  String? get toolCallName;
  @override
  Map<String, dynamic>? get toolCallInput;
  @override
  String? get toolCallOutput;
  @override
  bool get isFinished;
  @override
  TokenUsage? get tokenUsage;
  @override
  String? get modelId;
  @override
  String? get error;

  /// Create a copy of MessageChunk
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageChunkImplCopyWith<_$MessageChunkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
