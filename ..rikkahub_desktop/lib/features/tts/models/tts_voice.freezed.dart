// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tts_voice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TtsVoice _$TtsVoiceFromJson(Map<String, dynamic> json) {
  return _TtsVoice.fromJson(json);
}

/// @nodoc
mixin _$TtsVoice {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  VoiceLanguage get language => throw _privateConstructorUsedError;
  VoiceGender get gender => throw _privateConstructorUsedError;
  String? get previewUrl => throw _privateConstructorUsedError;
  bool get isNeural => throw _privateConstructorUsedError;
  int get sampleRateHertz => throw _privateConstructorUsedError;
  List<String>? get supportedFormats => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this TtsVoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TtsVoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TtsVoiceCopyWith<TtsVoice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TtsVoiceCopyWith<$Res> {
  factory $TtsVoiceCopyWith(TtsVoice value, $Res Function(TtsVoice) then) =
      _$TtsVoiceCopyWithImpl<$Res, TtsVoice>;
  @useResult
  $Res call({
    String id,
    String name,
    VoiceLanguage language,
    VoiceGender gender,
    String? previewUrl,
    bool isNeural,
    int sampleRateHertz,
    List<String>? supportedFormats,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$TtsVoiceCopyWithImpl<$Res, $Val extends TtsVoice>
    implements $TtsVoiceCopyWith<$Res> {
  _$TtsVoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TtsVoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? language = null,
    Object? gender = null,
    Object? previewUrl = freezed,
    Object? isNeural = null,
    Object? sampleRateHertz = null,
    Object? supportedFormats = freezed,
    Object? metadata = freezed,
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
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as VoiceLanguage,
            gender: null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as VoiceGender,
            previewUrl: freezed == previewUrl
                ? _value.previewUrl
                : previewUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            isNeural: null == isNeural
                ? _value.isNeural
                : isNeural // ignore: cast_nullable_to_non_nullable
                      as bool,
            sampleRateHertz: null == sampleRateHertz
                ? _value.sampleRateHertz
                : sampleRateHertz // ignore: cast_nullable_to_non_nullable
                      as int,
            supportedFormats: freezed == supportedFormats
                ? _value.supportedFormats
                : supportedFormats // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TtsVoiceImplCopyWith<$Res>
    implements $TtsVoiceCopyWith<$Res> {
  factory _$$TtsVoiceImplCopyWith(
    _$TtsVoiceImpl value,
    $Res Function(_$TtsVoiceImpl) then,
  ) = __$$TtsVoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    VoiceLanguage language,
    VoiceGender gender,
    String? previewUrl,
    bool isNeural,
    int sampleRateHertz,
    List<String>? supportedFormats,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$TtsVoiceImplCopyWithImpl<$Res>
    extends _$TtsVoiceCopyWithImpl<$Res, _$TtsVoiceImpl>
    implements _$$TtsVoiceImplCopyWith<$Res> {
  __$$TtsVoiceImplCopyWithImpl(
    _$TtsVoiceImpl _value,
    $Res Function(_$TtsVoiceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TtsVoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? language = null,
    Object? gender = null,
    Object? previewUrl = freezed,
    Object? isNeural = null,
    Object? sampleRateHertz = null,
    Object? supportedFormats = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$TtsVoiceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as VoiceLanguage,
        gender: null == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as VoiceGender,
        previewUrl: freezed == previewUrl
            ? _value.previewUrl
            : previewUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNeural: null == isNeural
            ? _value.isNeural
            : isNeural // ignore: cast_nullable_to_non_nullable
                  as bool,
        sampleRateHertz: null == sampleRateHertz
            ? _value.sampleRateHertz
            : sampleRateHertz // ignore: cast_nullable_to_non_nullable
                  as int,
        supportedFormats: freezed == supportedFormats
            ? _value._supportedFormats
            : supportedFormats // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TtsVoiceImpl implements _TtsVoice {
  const _$TtsVoiceImpl({
    required this.id,
    required this.name,
    this.language = VoiceLanguage.enUS,
    this.gender = VoiceGender.neutral,
    this.previewUrl,
    this.isNeural = false,
    this.sampleRateHertz = 0,
    final List<String>? supportedFormats,
    final Map<String, dynamic>? metadata,
  }) : _supportedFormats = supportedFormats,
       _metadata = metadata;

  factory _$TtsVoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$TtsVoiceImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final VoiceLanguage language;
  @override
  @JsonKey()
  final VoiceGender gender;
  @override
  final String? previewUrl;
  @override
  @JsonKey()
  final bool isNeural;
  @override
  @JsonKey()
  final int sampleRateHertz;
  final List<String>? _supportedFormats;
  @override
  List<String>? get supportedFormats {
    final value = _supportedFormats;
    if (value == null) return null;
    if (_supportedFormats is EqualUnmodifiableListView)
      return _supportedFormats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'TtsVoice(id: $id, name: $name, language: $language, gender: $gender, previewUrl: $previewUrl, isNeural: $isNeural, sampleRateHertz: $sampleRateHertz, supportedFormats: $supportedFormats, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TtsVoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.previewUrl, previewUrl) ||
                other.previewUrl == previewUrl) &&
            (identical(other.isNeural, isNeural) ||
                other.isNeural == isNeural) &&
            (identical(other.sampleRateHertz, sampleRateHertz) ||
                other.sampleRateHertz == sampleRateHertz) &&
            const DeepCollectionEquality().equals(
              other._supportedFormats,
              _supportedFormats,
            ) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    language,
    gender,
    previewUrl,
    isNeural,
    sampleRateHertz,
    const DeepCollectionEquality().hash(_supportedFormats),
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of TtsVoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TtsVoiceImplCopyWith<_$TtsVoiceImpl> get copyWith =>
      __$$TtsVoiceImplCopyWithImpl<_$TtsVoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TtsVoiceImplToJson(this);
  }
}

abstract class _TtsVoice implements TtsVoice {
  const factory _TtsVoice({
    required final String id,
    required final String name,
    final VoiceLanguage language,
    final VoiceGender gender,
    final String? previewUrl,
    final bool isNeural,
    final int sampleRateHertz,
    final List<String>? supportedFormats,
    final Map<String, dynamic>? metadata,
  }) = _$TtsVoiceImpl;

  factory _TtsVoice.fromJson(Map<String, dynamic> json) =
      _$TtsVoiceImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  VoiceLanguage get language;
  @override
  VoiceGender get gender;
  @override
  String? get previewUrl;
  @override
  bool get isNeural;
  @override
  int get sampleRateHertz;
  @override
  List<String>? get supportedFormats;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of TtsVoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TtsVoiceImplCopyWith<_$TtsVoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
