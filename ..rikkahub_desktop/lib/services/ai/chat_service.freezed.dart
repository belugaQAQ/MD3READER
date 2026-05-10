// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GenerationState {
  ChatSessionStatus get status => throw _privateConstructorUsedError;
  UIMessage? get currentResponse => throw _privateConstructorUsedError;
  List<UIMessage>? get pendingMessages => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  TokenUsage? get tokenUsage => throw _privateConstructorUsedError;

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerationStateCopyWith<GenerationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerationStateCopyWith<$Res> {
  factory $GenerationStateCopyWith(
    GenerationState value,
    $Res Function(GenerationState) then,
  ) = _$GenerationStateCopyWithImpl<$Res, GenerationState>;
  @useResult
  $Res call({
    ChatSessionStatus status,
    UIMessage? currentResponse,
    List<UIMessage>? pendingMessages,
    String? error,
    TokenUsage? tokenUsage,
  });

  $UIMessageCopyWith<$Res>? get currentResponse;
  $TokenUsageCopyWith<$Res>? get tokenUsage;
}

/// @nodoc
class _$GenerationStateCopyWithImpl<$Res, $Val extends GenerationState>
    implements $GenerationStateCopyWith<$Res> {
  _$GenerationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? currentResponse = freezed,
    Object? pendingMessages = freezed,
    Object? error = freezed,
    Object? tokenUsage = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ChatSessionStatus,
            currentResponse: freezed == currentResponse
                ? _value.currentResponse
                : currentResponse // ignore: cast_nullable_to_non_nullable
                      as UIMessage?,
            pendingMessages: freezed == pendingMessages
                ? _value.pendingMessages
                : pendingMessages // ignore: cast_nullable_to_non_nullable
                      as List<UIMessage>?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            tokenUsage: freezed == tokenUsage
                ? _value.tokenUsage
                : tokenUsage // ignore: cast_nullable_to_non_nullable
                      as TokenUsage?,
          )
          as $Val,
    );
  }

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UIMessageCopyWith<$Res>? get currentResponse {
    if (_value.currentResponse == null) {
      return null;
    }

    return $UIMessageCopyWith<$Res>(_value.currentResponse!, (value) {
      return _then(_value.copyWith(currentResponse: value) as $Val);
    });
  }

  /// Create a copy of GenerationState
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
abstract class _$$GenerationStateImplCopyWith<$Res>
    implements $GenerationStateCopyWith<$Res> {
  factory _$$GenerationStateImplCopyWith(
    _$GenerationStateImpl value,
    $Res Function(_$GenerationStateImpl) then,
  ) = __$$GenerationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    ChatSessionStatus status,
    UIMessage? currentResponse,
    List<UIMessage>? pendingMessages,
    String? error,
    TokenUsage? tokenUsage,
  });

  @override
  $UIMessageCopyWith<$Res>? get currentResponse;
  @override
  $TokenUsageCopyWith<$Res>? get tokenUsage;
}

/// @nodoc
class __$$GenerationStateImplCopyWithImpl<$Res>
    extends _$GenerationStateCopyWithImpl<$Res, _$GenerationStateImpl>
    implements _$$GenerationStateImplCopyWith<$Res> {
  __$$GenerationStateImplCopyWithImpl(
    _$GenerationStateImpl _value,
    $Res Function(_$GenerationStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? currentResponse = freezed,
    Object? pendingMessages = freezed,
    Object? error = freezed,
    Object? tokenUsage = freezed,
  }) {
    return _then(
      _$GenerationStateImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ChatSessionStatus,
        currentResponse: freezed == currentResponse
            ? _value.currentResponse
            : currentResponse // ignore: cast_nullable_to_non_nullable
                  as UIMessage?,
        pendingMessages: freezed == pendingMessages
            ? _value._pendingMessages
            : pendingMessages // ignore: cast_nullable_to_non_nullable
                  as List<UIMessage>?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        tokenUsage: freezed == tokenUsage
            ? _value.tokenUsage
            : tokenUsage // ignore: cast_nullable_to_non_nullable
                  as TokenUsage?,
      ),
    );
  }
}

/// @nodoc

class _$GenerationStateImpl implements _GenerationState {
  const _$GenerationStateImpl({
    this.status = ChatSessionStatus.idle,
    this.currentResponse,
    final List<UIMessage>? pendingMessages,
    this.error,
    this.tokenUsage,
  }) : _pendingMessages = pendingMessages;

  @override
  @JsonKey()
  final ChatSessionStatus status;
  @override
  final UIMessage? currentResponse;
  final List<UIMessage>? _pendingMessages;
  @override
  List<UIMessage>? get pendingMessages {
    final value = _pendingMessages;
    if (value == null) return null;
    if (_pendingMessages is EqualUnmodifiableListView) return _pendingMessages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? error;
  @override
  final TokenUsage? tokenUsage;

  @override
  String toString() {
    return 'GenerationState(status: $status, currentResponse: $currentResponse, pendingMessages: $pendingMessages, error: $error, tokenUsage: $tokenUsage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerationStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentResponse, currentResponse) ||
                other.currentResponse == currentResponse) &&
            const DeepCollectionEquality().equals(
              other._pendingMessages,
              _pendingMessages,
            ) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.tokenUsage, tokenUsage) ||
                other.tokenUsage == tokenUsage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    currentResponse,
    const DeepCollectionEquality().hash(_pendingMessages),
    error,
    tokenUsage,
  );

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerationStateImplCopyWith<_$GenerationStateImpl> get copyWith =>
      __$$GenerationStateImplCopyWithImpl<_$GenerationStateImpl>(
        this,
        _$identity,
      );
}

abstract class _GenerationState implements GenerationState {
  const factory _GenerationState({
    final ChatSessionStatus status,
    final UIMessage? currentResponse,
    final List<UIMessage>? pendingMessages,
    final String? error,
    final TokenUsage? tokenUsage,
  }) = _$GenerationStateImpl;

  @override
  ChatSessionStatus get status;
  @override
  UIMessage? get currentResponse;
  @override
  List<UIMessage>? get pendingMessages;
  @override
  String? get error;
  @override
  TokenUsage? get tokenUsage;

  /// Create a copy of GenerationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerationStateImplCopyWith<_$GenerationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
