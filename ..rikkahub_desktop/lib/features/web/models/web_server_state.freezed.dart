// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'web_server_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WebServerState {
  bool get isRunning => throw _privateConstructorUsedError;
  bool get isStarting => throw _privateConstructorUsedError;
  int? get port => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  bool get hasPassword => throw _privateConstructorUsedError;
  bool get localOnly => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of WebServerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WebServerStateCopyWith<WebServerState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebServerStateCopyWith<$Res> {
  factory $WebServerStateCopyWith(
    WebServerState value,
    $Res Function(WebServerState) then,
  ) = _$WebServerStateCopyWithImpl<$Res, WebServerState>;
  @useResult
  $Res call({
    bool isRunning,
    bool isStarting,
    int? port,
    String? address,
    bool hasPassword,
    bool localOnly,
    DateTime? startedAt,
    String? error,
  });
}

/// @nodoc
class _$WebServerStateCopyWithImpl<$Res, $Val extends WebServerState>
    implements $WebServerStateCopyWith<$Res> {
  _$WebServerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WebServerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isRunning = null,
    Object? isStarting = null,
    Object? port = freezed,
    Object? address = freezed,
    Object? hasPassword = null,
    Object? localOnly = null,
    Object? startedAt = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            isRunning: null == isRunning
                ? _value.isRunning
                : isRunning // ignore: cast_nullable_to_non_nullable
                      as bool,
            isStarting: null == isStarting
                ? _value.isStarting
                : isStarting // ignore: cast_nullable_to_non_nullable
                      as bool,
            port: freezed == port
                ? _value.port
                : port // ignore: cast_nullable_to_non_nullable
                      as int?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            hasPassword: null == hasPassword
                ? _value.hasPassword
                : hasPassword // ignore: cast_nullable_to_non_nullable
                      as bool,
            localOnly: null == localOnly
                ? _value.localOnly
                : localOnly // ignore: cast_nullable_to_non_nullable
                      as bool,
            startedAt: freezed == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WebServerStateImplCopyWith<$Res>
    implements $WebServerStateCopyWith<$Res> {
  factory _$$WebServerStateImplCopyWith(
    _$WebServerStateImpl value,
    $Res Function(_$WebServerStateImpl) then,
  ) = __$$WebServerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isRunning,
    bool isStarting,
    int? port,
    String? address,
    bool hasPassword,
    bool localOnly,
    DateTime? startedAt,
    String? error,
  });
}

/// @nodoc
class __$$WebServerStateImplCopyWithImpl<$Res>
    extends _$WebServerStateCopyWithImpl<$Res, _$WebServerStateImpl>
    implements _$$WebServerStateImplCopyWith<$Res> {
  __$$WebServerStateImplCopyWithImpl(
    _$WebServerStateImpl _value,
    $Res Function(_$WebServerStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WebServerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isRunning = null,
    Object? isStarting = null,
    Object? port = freezed,
    Object? address = freezed,
    Object? hasPassword = null,
    Object? localOnly = null,
    Object? startedAt = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$WebServerStateImpl(
        isRunning: null == isRunning
            ? _value.isRunning
            : isRunning // ignore: cast_nullable_to_non_nullable
                  as bool,
        isStarting: null == isStarting
            ? _value.isStarting
            : isStarting // ignore: cast_nullable_to_non_nullable
                  as bool,
        port: freezed == port
            ? _value.port
            : port // ignore: cast_nullable_to_non_nullable
                  as int?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        hasPassword: null == hasPassword
            ? _value.hasPassword
            : hasPassword // ignore: cast_nullable_to_non_nullable
                  as bool,
        localOnly: null == localOnly
            ? _value.localOnly
            : localOnly // ignore: cast_nullable_to_non_nullable
                  as bool,
        startedAt: freezed == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$WebServerStateImpl implements _WebServerState {
  const _$WebServerStateImpl({
    this.isRunning = false,
    this.isStarting = false,
    this.port,
    this.address,
    this.hasPassword = false,
    this.localOnly = true,
    this.startedAt,
    this.error,
  });

  @override
  @JsonKey()
  final bool isRunning;
  @override
  @JsonKey()
  final bool isStarting;
  @override
  final int? port;
  @override
  final String? address;
  @override
  @JsonKey()
  final bool hasPassword;
  @override
  @JsonKey()
  final bool localOnly;
  @override
  final DateTime? startedAt;
  @override
  final String? error;

  @override
  String toString() {
    return 'WebServerState(isRunning: $isRunning, isStarting: $isStarting, port: $port, address: $address, hasPassword: $hasPassword, localOnly: $localOnly, startedAt: $startedAt, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebServerStateImpl &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            (identical(other.isStarting, isStarting) ||
                other.isStarting == isStarting) &&
            (identical(other.port, port) || other.port == port) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.hasPassword, hasPassword) ||
                other.hasPassword == hasPassword) &&
            (identical(other.localOnly, localOnly) ||
                other.localOnly == localOnly) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isRunning,
    isStarting,
    port,
    address,
    hasPassword,
    localOnly,
    startedAt,
    error,
  );

  /// Create a copy of WebServerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WebServerStateImplCopyWith<_$WebServerStateImpl> get copyWith =>
      __$$WebServerStateImplCopyWithImpl<_$WebServerStateImpl>(
        this,
        _$identity,
      );
}

abstract class _WebServerState implements WebServerState {
  const factory _WebServerState({
    final bool isRunning,
    final bool isStarting,
    final int? port,
    final String? address,
    final bool hasPassword,
    final bool localOnly,
    final DateTime? startedAt,
    final String? error,
  }) = _$WebServerStateImpl;

  @override
  bool get isRunning;
  @override
  bool get isStarting;
  @override
  int? get port;
  @override
  String? get address;
  @override
  bool get hasPassword;
  @override
  bool get localOnly;
  @override
  DateTime? get startedAt;
  @override
  String? get error;

  /// Create a copy of WebServerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WebServerStateImplCopyWith<_$WebServerStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
