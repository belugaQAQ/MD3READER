// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TtsState {
  TtsPlaybackState get playbackState => throw _privateConstructorUsedError;
  String? get currentText => throw _privateConstructorUsedError;
  TtsVoice? get currentVoice => throw _privateConstructorUsedError;
  Duration? get duration => throw _privateConstructorUsedError;
  Duration? get position => throw _privateConstructorUsedError;
  double get volume => throw _privateConstructorUsedError;
  double get rate => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  List<String> get chunkQueue => throw _privateConstructorUsedError;
  int get currentChunkIndex => throw _privateConstructorUsedError;
  bool get isStreaming => throw _privateConstructorUsedError;

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TtsStateCopyWith<TtsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TtsStateCopyWith<$Res> {
  factory $TtsStateCopyWith(TtsState value, $Res Function(TtsState) then) =
      _$TtsStateCopyWithImpl<$Res, TtsState>;
  @useResult
  $Res call({
    TtsPlaybackState playbackState,
    String? currentText,
    TtsVoice? currentVoice,
    Duration? duration,
    Duration? position,
    double volume,
    double rate,
    String? error,
    List<String> chunkQueue,
    int currentChunkIndex,
    bool isStreaming,
  });

  $TtsVoiceCopyWith<$Res>? get currentVoice;
}

/// @nodoc
class _$TtsStateCopyWithImpl<$Res, $Val extends TtsState>
    implements $TtsStateCopyWith<$Res> {
  _$TtsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playbackState = null,
    Object? currentText = freezed,
    Object? currentVoice = freezed,
    Object? duration = freezed,
    Object? position = freezed,
    Object? volume = null,
    Object? rate = null,
    Object? error = freezed,
    Object? chunkQueue = null,
    Object? currentChunkIndex = null,
    Object? isStreaming = null,
  }) {
    return _then(
      _value.copyWith(
            playbackState: null == playbackState
                ? _value.playbackState
                : playbackState // ignore: cast_nullable_to_non_nullable
                      as TtsPlaybackState,
            currentText: freezed == currentText
                ? _value.currentText
                : currentText // ignore: cast_nullable_to_non_nullable
                      as String?,
            currentVoice: freezed == currentVoice
                ? _value.currentVoice
                : currentVoice // ignore: cast_nullable_to_non_nullable
                      as TtsVoice?,
            duration: freezed == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as Duration?,
            position: freezed == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as Duration?,
            volume: null == volume
                ? _value.volume
                : volume // ignore: cast_nullable_to_non_nullable
                      as double,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as double,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            chunkQueue: null == chunkQueue
                ? _value.chunkQueue
                : chunkQueue // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            currentChunkIndex: null == currentChunkIndex
                ? _value.currentChunkIndex
                : currentChunkIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            isStreaming: null == isStreaming
                ? _value.isStreaming
                : isStreaming // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TtsVoiceCopyWith<$Res>? get currentVoice {
    if (_value.currentVoice == null) {
      return null;
    }

    return $TtsVoiceCopyWith<$Res>(_value.currentVoice!, (value) {
      return _then(_value.copyWith(currentVoice: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TtsStateImplCopyWith<$Res>
    implements $TtsStateCopyWith<$Res> {
  factory _$$TtsStateImplCopyWith(
    _$TtsStateImpl value,
    $Res Function(_$TtsStateImpl) then,
  ) = __$$TtsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    TtsPlaybackState playbackState,
    String? currentText,
    TtsVoice? currentVoice,
    Duration? duration,
    Duration? position,
    double volume,
    double rate,
    String? error,
    List<String> chunkQueue,
    int currentChunkIndex,
    bool isStreaming,
  });

  @override
  $TtsVoiceCopyWith<$Res>? get currentVoice;
}

/// @nodoc
class __$$TtsStateImplCopyWithImpl<$Res>
    extends _$TtsStateCopyWithImpl<$Res, _$TtsStateImpl>
    implements _$$TtsStateImplCopyWith<$Res> {
  __$$TtsStateImplCopyWithImpl(
    _$TtsStateImpl _value,
    $Res Function(_$TtsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playbackState = null,
    Object? currentText = freezed,
    Object? currentVoice = freezed,
    Object? duration = freezed,
    Object? position = freezed,
    Object? volume = null,
    Object? rate = null,
    Object? error = freezed,
    Object? chunkQueue = null,
    Object? currentChunkIndex = null,
    Object? isStreaming = null,
  }) {
    return _then(
      _$TtsStateImpl(
        playbackState: null == playbackState
            ? _value.playbackState
            : playbackState // ignore: cast_nullable_to_non_nullable
                  as TtsPlaybackState,
        currentText: freezed == currentText
            ? _value.currentText
            : currentText // ignore: cast_nullable_to_non_nullable
                  as String?,
        currentVoice: freezed == currentVoice
            ? _value.currentVoice
            : currentVoice // ignore: cast_nullable_to_non_nullable
                  as TtsVoice?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        position: freezed == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        volume: null == volume
            ? _value.volume
            : volume // ignore: cast_nullable_to_non_nullable
                  as double,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as double,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        chunkQueue: null == chunkQueue
            ? _value._chunkQueue
            : chunkQueue // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        currentChunkIndex: null == currentChunkIndex
            ? _value.currentChunkIndex
            : currentChunkIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        isStreaming: null == isStreaming
            ? _value.isStreaming
            : isStreaming // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$TtsStateImpl implements _TtsState {
  const _$TtsStateImpl({
    this.playbackState = TtsPlaybackState.idle,
    this.currentText,
    this.currentVoice,
    this.duration,
    this.position,
    this.volume = 1.0,
    this.rate = 1.0,
    this.error,
    final List<String> chunkQueue = const [],
    this.currentChunkIndex = 0,
    this.isStreaming = false,
  }) : _chunkQueue = chunkQueue;

  @override
  @JsonKey()
  final TtsPlaybackState playbackState;
  @override
  final String? currentText;
  @override
  final TtsVoice? currentVoice;
  @override
  final Duration? duration;
  @override
  final Duration? position;
  @override
  @JsonKey()
  final double volume;
  @override
  @JsonKey()
  final double rate;
  @override
  final String? error;
  final List<String> _chunkQueue;
  @override
  @JsonKey()
  List<String> get chunkQueue {
    if (_chunkQueue is EqualUnmodifiableListView) return _chunkQueue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chunkQueue);
  }

  @override
  @JsonKey()
  final int currentChunkIndex;
  @override
  @JsonKey()
  final bool isStreaming;

  @override
  String toString() {
    return 'TtsState(playbackState: $playbackState, currentText: $currentText, currentVoice: $currentVoice, duration: $duration, position: $position, volume: $volume, rate: $rate, error: $error, chunkQueue: $chunkQueue, currentChunkIndex: $currentChunkIndex, isStreaming: $isStreaming)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TtsStateImpl &&
            (identical(other.playbackState, playbackState) ||
                other.playbackState == playbackState) &&
            (identical(other.currentText, currentText) ||
                other.currentText == currentText) &&
            (identical(other.currentVoice, currentVoice) ||
                other.currentVoice == currentVoice) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(
              other._chunkQueue,
              _chunkQueue,
            ) &&
            (identical(other.currentChunkIndex, currentChunkIndex) ||
                other.currentChunkIndex == currentChunkIndex) &&
            (identical(other.isStreaming, isStreaming) ||
                other.isStreaming == isStreaming));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    playbackState,
    currentText,
    currentVoice,
    duration,
    position,
    volume,
    rate,
    error,
    const DeepCollectionEquality().hash(_chunkQueue),
    currentChunkIndex,
    isStreaming,
  );

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TtsStateImplCopyWith<_$TtsStateImpl> get copyWith =>
      __$$TtsStateImplCopyWithImpl<_$TtsStateImpl>(this, _$identity);
}

abstract class _TtsState implements TtsState {
  const factory _TtsState({
    final TtsPlaybackState playbackState,
    final String? currentText,
    final TtsVoice? currentVoice,
    final Duration? duration,
    final Duration? position,
    final double volume,
    final double rate,
    final String? error,
    final List<String> chunkQueue,
    final int currentChunkIndex,
    final bool isStreaming,
  }) = _$TtsStateImpl;

  @override
  TtsPlaybackState get playbackState;
  @override
  String? get currentText;
  @override
  TtsVoice? get currentVoice;
  @override
  Duration? get duration;
  @override
  Duration? get position;
  @override
  double get volume;
  @override
  double get rate;
  @override
  String? get error;
  @override
  List<String> get chunkQueue;
  @override
  int get currentChunkIndex;
  @override
  bool get isStreaming;

  /// Create a copy of TtsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TtsStateImplCopyWith<_$TtsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
