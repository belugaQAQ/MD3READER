// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_service_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SearchServiceOptions _$SearchServiceOptionsFromJson(Map<String, dynamic> json) {
  return _SearchServiceOptions.fromJson(json);
}

/// @nodoc
mixin _$SearchServiceOptions {
  String? get apiKey => throw _privateConstructorUsedError;
  String? get apiUrl => throw _privateConstructorUsedError;
  int? get maxResults => throw _privateConstructorUsedError;
  int? get depth => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  Map<String, dynamic>? get extraParams => throw _privateConstructorUsedError;

  /// Serializes this SearchServiceOptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchServiceOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchServiceOptionsCopyWith<SearchServiceOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchServiceOptionsCopyWith<$Res> {
  factory $SearchServiceOptionsCopyWith(
    SearchServiceOptions value,
    $Res Function(SearchServiceOptions) then,
  ) = _$SearchServiceOptionsCopyWithImpl<$Res, SearchServiceOptions>;
  @useResult
  $Res call({
    String? apiKey,
    String? apiUrl,
    int? maxResults,
    int? depth,
    String? model,
    Map<String, dynamic>? extraParams,
  });
}

/// @nodoc
class _$SearchServiceOptionsCopyWithImpl<
  $Res,
  $Val extends SearchServiceOptions
>
    implements $SearchServiceOptionsCopyWith<$Res> {
  _$SearchServiceOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchServiceOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiKey = freezed,
    Object? apiUrl = freezed,
    Object? maxResults = freezed,
    Object? depth = freezed,
    Object? model = freezed,
    Object? extraParams = freezed,
  }) {
    return _then(
      _value.copyWith(
            apiKey: freezed == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            apiUrl: freezed == apiUrl
                ? _value.apiUrl
                : apiUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            maxResults: freezed == maxResults
                ? _value.maxResults
                : maxResults // ignore: cast_nullable_to_non_nullable
                      as int?,
            depth: freezed == depth
                ? _value.depth
                : depth // ignore: cast_nullable_to_non_nullable
                      as int?,
            model: freezed == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$SearchServiceOptionsImplCopyWith<$Res>
    implements $SearchServiceOptionsCopyWith<$Res> {
  factory _$$SearchServiceOptionsImplCopyWith(
    _$SearchServiceOptionsImpl value,
    $Res Function(_$SearchServiceOptionsImpl) then,
  ) = __$$SearchServiceOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? apiKey,
    String? apiUrl,
    int? maxResults,
    int? depth,
    String? model,
    Map<String, dynamic>? extraParams,
  });
}

/// @nodoc
class __$$SearchServiceOptionsImplCopyWithImpl<$Res>
    extends _$SearchServiceOptionsCopyWithImpl<$Res, _$SearchServiceOptionsImpl>
    implements _$$SearchServiceOptionsImplCopyWith<$Res> {
  __$$SearchServiceOptionsImplCopyWithImpl(
    _$SearchServiceOptionsImpl _value,
    $Res Function(_$SearchServiceOptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchServiceOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiKey = freezed,
    Object? apiUrl = freezed,
    Object? maxResults = freezed,
    Object? depth = freezed,
    Object? model = freezed,
    Object? extraParams = freezed,
  }) {
    return _then(
      _$SearchServiceOptionsImpl(
        apiKey: freezed == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        apiUrl: freezed == apiUrl
            ? _value.apiUrl
            : apiUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        maxResults: freezed == maxResults
            ? _value.maxResults
            : maxResults // ignore: cast_nullable_to_non_nullable
                  as int?,
        depth: freezed == depth
            ? _value.depth
            : depth // ignore: cast_nullable_to_non_nullable
                  as int?,
        model: freezed == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$SearchServiceOptionsImpl implements _SearchServiceOptions {
  const _$SearchServiceOptionsImpl({
    this.apiKey,
    this.apiUrl,
    this.maxResults,
    this.depth,
    this.model,
    final Map<String, dynamic>? extraParams,
  }) : _extraParams = extraParams;

  factory _$SearchServiceOptionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchServiceOptionsImplFromJson(json);

  @override
  final String? apiKey;
  @override
  final String? apiUrl;
  @override
  final int? maxResults;
  @override
  final int? depth;
  @override
  final String? model;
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
    return 'SearchServiceOptions(apiKey: $apiKey, apiUrl: $apiUrl, maxResults: $maxResults, depth: $depth, model: $model, extraParams: $extraParams)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchServiceOptionsImpl &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.apiUrl, apiUrl) || other.apiUrl == apiUrl) &&
            (identical(other.maxResults, maxResults) ||
                other.maxResults == maxResults) &&
            (identical(other.depth, depth) || other.depth == depth) &&
            (identical(other.model, model) || other.model == model) &&
            const DeepCollectionEquality().equals(
              other._extraParams,
              _extraParams,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    apiKey,
    apiUrl,
    maxResults,
    depth,
    model,
    const DeepCollectionEquality().hash(_extraParams),
  );

  /// Create a copy of SearchServiceOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchServiceOptionsImplCopyWith<_$SearchServiceOptionsImpl>
  get copyWith =>
      __$$SearchServiceOptionsImplCopyWithImpl<_$SearchServiceOptionsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchServiceOptionsImplToJson(this);
  }
}

abstract class _SearchServiceOptions implements SearchServiceOptions {
  const factory _SearchServiceOptions({
    final String? apiKey,
    final String? apiUrl,
    final int? maxResults,
    final int? depth,
    final String? model,
    final Map<String, dynamic>? extraParams,
  }) = _$SearchServiceOptionsImpl;

  factory _SearchServiceOptions.fromJson(Map<String, dynamic> json) =
      _$SearchServiceOptionsImpl.fromJson;

  @override
  String? get apiKey;
  @override
  String? get apiUrl;
  @override
  int? get maxResults;
  @override
  int? get depth;
  @override
  String? get model;
  @override
  Map<String, dynamic>? get extraParams;

  /// Create a copy of SearchServiceOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchServiceOptionsImplCopyWith<_$SearchServiceOptionsImpl>
  get copyWith => throw _privateConstructorUsedError;
}
