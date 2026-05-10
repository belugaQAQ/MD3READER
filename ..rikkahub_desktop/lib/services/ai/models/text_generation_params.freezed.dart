// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_generation_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TextGenerationParams _$TextGenerationParamsFromJson(Map<String, dynamic> json) {
  return _TextGenerationParams.fromJson(json);
}

/// @nodoc
mixin _$TextGenerationParams {
  String? get modelId => throw _privateConstructorUsedError;
  double? get temperature => throw _privateConstructorUsedError;
  double? get topP => throw _privateConstructorUsedError;
  int? get maxTokens => throw _privateConstructorUsedError;
  int? get thinkingBudget => throw _privateConstructorUsedError;
  List<String>? get stopSequences => throw _privateConstructorUsedError;
  int? get contextSize => throw _privateConstructorUsedError;

  /// Serializes this TextGenerationParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TextGenerationParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TextGenerationParamsCopyWith<TextGenerationParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TextGenerationParamsCopyWith<$Res> {
  factory $TextGenerationParamsCopyWith(
    TextGenerationParams value,
    $Res Function(TextGenerationParams) then,
  ) = _$TextGenerationParamsCopyWithImpl<$Res, TextGenerationParams>;
  @useResult
  $Res call({
    String? modelId,
    double? temperature,
    double? topP,
    int? maxTokens,
    int? thinkingBudget,
    List<String>? stopSequences,
    int? contextSize,
  });
}

/// @nodoc
class _$TextGenerationParamsCopyWithImpl<
  $Res,
  $Val extends TextGenerationParams
>
    implements $TextGenerationParamsCopyWith<$Res> {
  _$TextGenerationParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TextGenerationParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? modelId = freezed,
    Object? temperature = freezed,
    Object? topP = freezed,
    Object? maxTokens = freezed,
    Object? thinkingBudget = freezed,
    Object? stopSequences = freezed,
    Object? contextSize = freezed,
  }) {
    return _then(
      _value.copyWith(
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            temperature: freezed == temperature
                ? _value.temperature
                : temperature // ignore: cast_nullable_to_non_nullable
                      as double?,
            topP: freezed == topP
                ? _value.topP
                : topP // ignore: cast_nullable_to_non_nullable
                      as double?,
            maxTokens: freezed == maxTokens
                ? _value.maxTokens
                : maxTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            thinkingBudget: freezed == thinkingBudget
                ? _value.thinkingBudget
                : thinkingBudget // ignore: cast_nullable_to_non_nullable
                      as int?,
            stopSequences: freezed == stopSequences
                ? _value.stopSequences
                : stopSequences // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            contextSize: freezed == contextSize
                ? _value.contextSize
                : contextSize // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TextGenerationParamsImplCopyWith<$Res>
    implements $TextGenerationParamsCopyWith<$Res> {
  factory _$$TextGenerationParamsImplCopyWith(
    _$TextGenerationParamsImpl value,
    $Res Function(_$TextGenerationParamsImpl) then,
  ) = __$$TextGenerationParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? modelId,
    double? temperature,
    double? topP,
    int? maxTokens,
    int? thinkingBudget,
    List<String>? stopSequences,
    int? contextSize,
  });
}

/// @nodoc
class __$$TextGenerationParamsImplCopyWithImpl<$Res>
    extends _$TextGenerationParamsCopyWithImpl<$Res, _$TextGenerationParamsImpl>
    implements _$$TextGenerationParamsImplCopyWith<$Res> {
  __$$TextGenerationParamsImplCopyWithImpl(
    _$TextGenerationParamsImpl _value,
    $Res Function(_$TextGenerationParamsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TextGenerationParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? modelId = freezed,
    Object? temperature = freezed,
    Object? topP = freezed,
    Object? maxTokens = freezed,
    Object? thinkingBudget = freezed,
    Object? stopSequences = freezed,
    Object? contextSize = freezed,
  }) {
    return _then(
      _$TextGenerationParamsImpl(
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        temperature: freezed == temperature
            ? _value.temperature
            : temperature // ignore: cast_nullable_to_non_nullable
                  as double?,
        topP: freezed == topP
            ? _value.topP
            : topP // ignore: cast_nullable_to_non_nullable
                  as double?,
        maxTokens: freezed == maxTokens
            ? _value.maxTokens
            : maxTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        thinkingBudget: freezed == thinkingBudget
            ? _value.thinkingBudget
            : thinkingBudget // ignore: cast_nullable_to_non_nullable
                  as int?,
        stopSequences: freezed == stopSequences
            ? _value._stopSequences
            : stopSequences // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        contextSize: freezed == contextSize
            ? _value.contextSize
            : contextSize // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextGenerationParamsImpl implements _TextGenerationParams {
  const _$TextGenerationParamsImpl({
    this.modelId,
    this.temperature,
    this.topP,
    this.maxTokens,
    this.thinkingBudget,
    final List<String>? stopSequences,
    this.contextSize,
  }) : _stopSequences = stopSequences;

  factory _$TextGenerationParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextGenerationParamsImplFromJson(json);

  @override
  final String? modelId;
  @override
  final double? temperature;
  @override
  final double? topP;
  @override
  final int? maxTokens;
  @override
  final int? thinkingBudget;
  final List<String>? _stopSequences;
  @override
  List<String>? get stopSequences {
    final value = _stopSequences;
    if (value == null) return null;
    if (_stopSequences is EqualUnmodifiableListView) return _stopSequences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? contextSize;

  @override
  String toString() {
    return 'TextGenerationParams(modelId: $modelId, temperature: $temperature, topP: $topP, maxTokens: $maxTokens, thinkingBudget: $thinkingBudget, stopSequences: $stopSequences, contextSize: $contextSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextGenerationParamsImpl &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.topP, topP) || other.topP == topP) &&
            (identical(other.maxTokens, maxTokens) ||
                other.maxTokens == maxTokens) &&
            (identical(other.thinkingBudget, thinkingBudget) ||
                other.thinkingBudget == thinkingBudget) &&
            const DeepCollectionEquality().equals(
              other._stopSequences,
              _stopSequences,
            ) &&
            (identical(other.contextSize, contextSize) ||
                other.contextSize == contextSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    modelId,
    temperature,
    topP,
    maxTokens,
    thinkingBudget,
    const DeepCollectionEquality().hash(_stopSequences),
    contextSize,
  );

  /// Create a copy of TextGenerationParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextGenerationParamsImplCopyWith<_$TextGenerationParamsImpl>
  get copyWith =>
      __$$TextGenerationParamsImplCopyWithImpl<_$TextGenerationParamsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TextGenerationParamsImplToJson(this);
  }
}

abstract class _TextGenerationParams implements TextGenerationParams {
  const factory _TextGenerationParams({
    final String? modelId,
    final double? temperature,
    final double? topP,
    final int? maxTokens,
    final int? thinkingBudget,
    final List<String>? stopSequences,
    final int? contextSize,
  }) = _$TextGenerationParamsImpl;

  factory _TextGenerationParams.fromJson(Map<String, dynamic> json) =
      _$TextGenerationParamsImpl.fromJson;

  @override
  String? get modelId;
  @override
  double? get temperature;
  @override
  double? get topP;
  @override
  int? get maxTokens;
  @override
  int? get thinkingBudget;
  @override
  List<String>? get stopSequences;
  @override
  int? get contextSize;

  /// Create a copy of TextGenerationParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextGenerationParamsImplCopyWith<_$TextGenerationParamsImpl>
  get copyWith => throw _privateConstructorUsedError;
}
