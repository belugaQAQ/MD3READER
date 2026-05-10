// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UIMessagePart _$UIMessagePartFromJson(Map<String, dynamic> json) {
  switch (json['type']) {
    case 'Text':
      return TextPart.fromJson(json);
    case 'Image':
      return ImagePart.fromJson(json);
    case 'Video':
      return VideoPart.fromJson(json);
    case 'Audio':
      return AudioPart.fromJson(json);
    case 'Document':
      return DocumentPart.fromJson(json);
    case 'Reasoning':
      return ReasoningPart.fromJson(json);
    case 'Tool':
      return ToolPart.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'type',
        'UIMessagePart',
        'Invalid union type "${json['type']}"!',
      );
  }
}

/// @nodoc
mixin _$UIMessagePart {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Serializes this UIMessagePart to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UIMessagePartCopyWith<$Res> {
  factory $UIMessagePartCopyWith(
    UIMessagePart value,
    $Res Function(UIMessagePart) then,
  ) = _$UIMessagePartCopyWithImpl<$Res, UIMessagePart>;
}

/// @nodoc
class _$UIMessagePartCopyWithImpl<$Res, $Val extends UIMessagePart>
    implements $UIMessagePartCopyWith<$Res> {
  _$UIMessagePartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TextPartImplCopyWith<$Res> {
  factory _$$TextPartImplCopyWith(
    _$TextPartImpl value,
    $Res Function(_$TextPartImpl) then,
  ) = __$$TextPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String content});
}

/// @nodoc
class __$$TextPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$TextPartImpl>
    implements _$$TextPartImplCopyWith<$Res> {
  __$$TextPartImplCopyWithImpl(
    _$TextPartImpl _value,
    $Res Function(_$TextPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? content = null}) {
    return _then(
      _$TextPartImpl(
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextPartImpl implements TextPart {
  _$TextPartImpl({required this.content, final String? $type})
    : $type = $type ?? 'Text';

  factory _$TextPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextPartImplFromJson(json);

  @override
  final String content;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.text(content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextPartImpl &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, content);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextPartImplCopyWith<_$TextPartImpl> get copyWith =>
      __$$TextPartImplCopyWithImpl<_$TextPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return text(content);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return text?.call(content);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(content);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return text(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return text?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$TextPartImplToJson(this);
  }
}

abstract class TextPart implements UIMessagePart {
  factory TextPart({required final String content}) = _$TextPartImpl;

  factory TextPart.fromJson(Map<String, dynamic> json) =
      _$TextPartImpl.fromJson;

  String get content;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextPartImplCopyWith<_$TextPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ImagePartImplCopyWith<$Res> {
  factory _$$ImagePartImplCopyWith(
    _$ImagePartImpl value,
    $Res Function(_$ImagePartImpl) then,
  ) = __$$ImagePartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String url, String? base64, String? mimeType});
}

/// @nodoc
class __$$ImagePartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$ImagePartImpl>
    implements _$$ImagePartImplCopyWith<$Res> {
  __$$ImagePartImplCopyWithImpl(
    _$ImagePartImpl _value,
    $Res Function(_$ImagePartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? base64 = freezed,
    Object? mimeType = freezed,
  }) {
    return _then(
      _$ImagePartImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        base64: freezed == base64
            ? _value.base64
            : base64 // ignore: cast_nullable_to_non_nullable
                  as String?,
        mimeType: freezed == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImagePartImpl implements ImagePart {
  _$ImagePartImpl({
    required this.url,
    this.base64,
    this.mimeType,
    final String? $type,
  }) : $type = $type ?? 'Image';

  factory _$ImagePartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImagePartImplFromJson(json);

  @override
  final String url;
  @override
  final String? base64;
  @override
  final String? mimeType;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.image(url: $url, base64: $base64, mimeType: $mimeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImagePartImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.base64, base64) || other.base64 == base64) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url, base64, mimeType);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImagePartImplCopyWith<_$ImagePartImpl> get copyWith =>
      __$$ImagePartImplCopyWithImpl<_$ImagePartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return image(url, base64, mimeType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return image?.call(url, base64, mimeType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(url, base64, mimeType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return image(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return image?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ImagePartImplToJson(this);
  }
}

abstract class ImagePart implements UIMessagePart {
  factory ImagePart({
    required final String url,
    final String? base64,
    final String? mimeType,
  }) = _$ImagePartImpl;

  factory ImagePart.fromJson(Map<String, dynamic> json) =
      _$ImagePartImpl.fromJson;

  String get url;
  String? get base64;
  String? get mimeType;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImagePartImplCopyWith<_$ImagePartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VideoPartImplCopyWith<$Res> {
  factory _$$VideoPartImplCopyWith(
    _$VideoPartImpl value,
    $Res Function(_$VideoPartImpl) then,
  ) = __$$VideoPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$VideoPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$VideoPartImpl>
    implements _$$VideoPartImplCopyWith<$Res> {
  __$$VideoPartImplCopyWithImpl(
    _$VideoPartImpl _value,
    $Res Function(_$VideoPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null}) {
    return _then(
      _$VideoPartImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoPartImpl implements VideoPart {
  _$VideoPartImpl({required this.url, final String? $type})
    : $type = $type ?? 'Video';

  factory _$VideoPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoPartImplFromJson(json);

  @override
  final String url;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.video(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoPartImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoPartImplCopyWith<_$VideoPartImpl> get copyWith =>
      __$$VideoPartImplCopyWithImpl<_$VideoPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return video(url);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return video?.call(url);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (video != null) {
      return video(url);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return video(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return video?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (video != null) {
      return video(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoPartImplToJson(this);
  }
}

abstract class VideoPart implements UIMessagePart {
  factory VideoPart({required final String url}) = _$VideoPartImpl;

  factory VideoPart.fromJson(Map<String, dynamic> json) =
      _$VideoPartImpl.fromJson;

  String get url;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoPartImplCopyWith<_$VideoPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AudioPartImplCopyWith<$Res> {
  factory _$$AudioPartImplCopyWith(
    _$AudioPartImpl value,
    $Res Function(_$AudioPartImpl) then,
  ) = __$$AudioPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$AudioPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$AudioPartImpl>
    implements _$$AudioPartImplCopyWith<$Res> {
  __$$AudioPartImplCopyWithImpl(
    _$AudioPartImpl _value,
    $Res Function(_$AudioPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null}) {
    return _then(
      _$AudioPartImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AudioPartImpl implements AudioPart {
  _$AudioPartImpl({required this.url, final String? $type})
    : $type = $type ?? 'Audio';

  factory _$AudioPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioPartImplFromJson(json);

  @override
  final String url;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.audio(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioPartImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioPartImplCopyWith<_$AudioPartImpl> get copyWith =>
      __$$AudioPartImplCopyWithImpl<_$AudioPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return audio(url);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return audio?.call(url);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (audio != null) {
      return audio(url);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return audio(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return audio?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (audio != null) {
      return audio(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioPartImplToJson(this);
  }
}

abstract class AudioPart implements UIMessagePart {
  factory AudioPart({required final String url}) = _$AudioPartImpl;

  factory AudioPart.fromJson(Map<String, dynamic> json) =
      _$AudioPartImpl.fromJson;

  String get url;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AudioPartImplCopyWith<_$AudioPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DocumentPartImplCopyWith<$Res> {
  factory _$$DocumentPartImplCopyWith(
    _$DocumentPartImpl value,
    $Res Function(_$DocumentPartImpl) then,
  ) = __$$DocumentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String fileName, String mimeType, String content, int? pageCount});
}

/// @nodoc
class __$$DocumentPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$DocumentPartImpl>
    implements _$$DocumentPartImplCopyWith<$Res> {
  __$$DocumentPartImplCopyWithImpl(
    _$DocumentPartImpl _value,
    $Res Function(_$DocumentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? mimeType = null,
    Object? content = null,
    Object? pageCount = freezed,
  }) {
    return _then(
      _$DocumentPartImpl(
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        pageCount: freezed == pageCount
            ? _value.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentPartImpl implements DocumentPart {
  _$DocumentPartImpl({
    required this.fileName,
    required this.mimeType,
    required this.content,
    this.pageCount,
    final String? $type,
  }) : $type = $type ?? 'Document';

  factory _$DocumentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentPartImplFromJson(json);

  @override
  final String fileName;
  @override
  final String mimeType;
  @override
  final String content;
  @override
  final int? pageCount;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.document(fileName: $fileName, mimeType: $mimeType, content: $content, pageCount: $pageCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentPartImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fileName, mimeType, content, pageCount);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentPartImplCopyWith<_$DocumentPartImpl> get copyWith =>
      __$$DocumentPartImplCopyWithImpl<_$DocumentPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return document(fileName, mimeType, content, pageCount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return document?.call(fileName, mimeType, content, pageCount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (document != null) {
      return document(fileName, mimeType, content, pageCount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return document(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return document?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (document != null) {
      return document(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentPartImplToJson(this);
  }
}

abstract class DocumentPart implements UIMessagePart {
  factory DocumentPart({
    required final String fileName,
    required final String mimeType,
    required final String content,
    final int? pageCount,
  }) = _$DocumentPartImpl;

  factory DocumentPart.fromJson(Map<String, dynamic> json) =
      _$DocumentPartImpl.fromJson;

  String get fileName;
  String get mimeType;
  String get content;
  int? get pageCount;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentPartImplCopyWith<_$DocumentPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReasoningPartImplCopyWith<$Res> {
  factory _$$ReasoningPartImplCopyWith(
    _$ReasoningPartImpl value,
    $Res Function(_$ReasoningPartImpl) then,
  ) = __$$ReasoningPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text, List<String>? signatures});
}

/// @nodoc
class __$$ReasoningPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$ReasoningPartImpl>
    implements _$$ReasoningPartImplCopyWith<$Res> {
  __$$ReasoningPartImplCopyWithImpl(
    _$ReasoningPartImpl _value,
    $Res Function(_$ReasoningPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null, Object? signatures = freezed}) {
    return _then(
      _$ReasoningPartImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        signatures: freezed == signatures
            ? _value._signatures
            : signatures // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReasoningPartImpl implements ReasoningPart {
  _$ReasoningPartImpl({
    required this.text,
    final List<String>? signatures,
    final String? $type,
  }) : _signatures = signatures,
       $type = $type ?? 'Reasoning';

  factory _$ReasoningPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReasoningPartImplFromJson(json);

  @override
  final String text;
  final List<String>? _signatures;
  @override
  List<String>? get signatures {
    final value = _signatures;
    if (value == null) return null;
    if (_signatures is EqualUnmodifiableListView) return _signatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.reasoning(text: $text, signatures: $signatures)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReasoningPartImpl &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(
              other._signatures,
              _signatures,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    text,
    const DeepCollectionEquality().hash(_signatures),
  );

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReasoningPartImplCopyWith<_$ReasoningPartImpl> get copyWith =>
      __$$ReasoningPartImplCopyWithImpl<_$ReasoningPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return reasoning(this.text, signatures);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return reasoning?.call(this.text, signatures);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (reasoning != null) {
      return reasoning(this.text, signatures);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return reasoning(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return reasoning?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (reasoning != null) {
      return reasoning(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ReasoningPartImplToJson(this);
  }
}

abstract class ReasoningPart implements UIMessagePart {
  factory ReasoningPart({
    required final String text,
    final List<String>? signatures,
  }) = _$ReasoningPartImpl;

  factory ReasoningPart.fromJson(Map<String, dynamic> json) =
      _$ReasoningPartImpl.fromJson;

  String get text;
  List<String>? get signatures;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReasoningPartImplCopyWith<_$ReasoningPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolPartImplCopyWith<$Res> {
  factory _$$ToolPartImplCopyWith(
    _$ToolPartImpl value,
    $Res Function(_$ToolPartImpl) then,
  ) = __$$ToolPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String id,
    String name,
    Map<String, dynamic> input,
    String? output,
    ToolApprovalState approvalState,
  });
}

/// @nodoc
class __$$ToolPartImplCopyWithImpl<$Res>
    extends _$UIMessagePartCopyWithImpl<$Res, _$ToolPartImpl>
    implements _$$ToolPartImplCopyWith<$Res> {
  __$$ToolPartImplCopyWithImpl(
    _$ToolPartImpl _value,
    $Res Function(_$ToolPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? input = null,
    Object? output = freezed,
    Object? approvalState = null,
  }) {
    return _then(
      _$ToolPartImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        input: null == input
            ? _value._input
            : input // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        output: freezed == output
            ? _value.output
            : output // ignore: cast_nullable_to_non_nullable
                  as String?,
        approvalState: null == approvalState
            ? _value.approvalState
            : approvalState // ignore: cast_nullable_to_non_nullable
                  as ToolApprovalState,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ToolPartImpl implements ToolPart {
  _$ToolPartImpl({
    required this.id,
    required this.name,
    required final Map<String, dynamic> input,
    this.output,
    this.approvalState = ToolApprovalState.auto,
    final String? $type,
  }) : _input = input,
       $type = $type ?? 'Tool';

  factory _$ToolPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ToolPartImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  final Map<String, dynamic> _input;
  @override
  Map<String, dynamic> get input {
    if (_input is EqualUnmodifiableMapView) return _input;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_input);
  }

  @override
  final String? output;
  @override
  @JsonKey()
  final ToolApprovalState approvalState;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'UIMessagePart.tool(id: $id, name: $name, input: $input, output: $output, approvalState: $approvalState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolPartImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._input, _input) &&
            (identical(other.output, output) || other.output == output) &&
            (identical(other.approvalState, approvalState) ||
                other.approvalState == approvalState));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_input),
    output,
    approvalState,
  );

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolPartImplCopyWith<_$ToolPartImpl> get copyWith =>
      __$$ToolPartImplCopyWithImpl<_$ToolPartImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String content) text,
    required TResult Function(String url, String? base64, String? mimeType)
    image,
    required TResult Function(String url) video,
    required TResult Function(String url) audio,
    required TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )
    document,
    required TResult Function(String text, List<String>? signatures) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )
    tool,
  }) {
    return tool(id, name, input, output, approvalState);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String content)? text,
    TResult? Function(String url, String? base64, String? mimeType)? image,
    TResult? Function(String url)? video,
    TResult? Function(String url)? audio,
    TResult? Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult? Function(String text, List<String>? signatures)? reasoning,
    TResult? Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
  }) {
    return tool?.call(id, name, input, output, approvalState);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String content)? text,
    TResult Function(String url, String? base64, String? mimeType)? image,
    TResult Function(String url)? video,
    TResult Function(String url)? audio,
    TResult Function(
      String fileName,
      String mimeType,
      String content,
      int? pageCount,
    )?
    document,
    TResult Function(String text, List<String>? signatures)? reasoning,
    TResult Function(
      String id,
      String name,
      Map<String, dynamic> input,
      String? output,
      ToolApprovalState approvalState,
    )?
    tool,
    required TResult orElse(),
  }) {
    if (tool != null) {
      return tool(id, name, input, output, approvalState);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextPart value) text,
    required TResult Function(ImagePart value) image,
    required TResult Function(VideoPart value) video,
    required TResult Function(AudioPart value) audio,
    required TResult Function(DocumentPart value) document,
    required TResult Function(ReasoningPart value) reasoning,
    required TResult Function(ToolPart value) tool,
  }) {
    return tool(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextPart value)? text,
    TResult? Function(ImagePart value)? image,
    TResult? Function(VideoPart value)? video,
    TResult? Function(AudioPart value)? audio,
    TResult? Function(DocumentPart value)? document,
    TResult? Function(ReasoningPart value)? reasoning,
    TResult? Function(ToolPart value)? tool,
  }) {
    return tool?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextPart value)? text,
    TResult Function(ImagePart value)? image,
    TResult Function(VideoPart value)? video,
    TResult Function(AudioPart value)? audio,
    TResult Function(DocumentPart value)? document,
    TResult Function(ReasoningPart value)? reasoning,
    TResult Function(ToolPart value)? tool,
    required TResult orElse(),
  }) {
    if (tool != null) {
      return tool(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ToolPartImplToJson(this);
  }
}

abstract class ToolPart implements UIMessagePart {
  factory ToolPart({
    required final String id,
    required final String name,
    required final Map<String, dynamic> input,
    final String? output,
    final ToolApprovalState approvalState,
  }) = _$ToolPartImpl;

  factory ToolPart.fromJson(Map<String, dynamic> json) =
      _$ToolPartImpl.fromJson;

  String get id;
  String get name;
  Map<String, dynamic> get input;
  String? get output;
  ToolApprovalState get approvalState;

  /// Create a copy of UIMessagePart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolPartImplCopyWith<_$ToolPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenUsage _$TokenUsageFromJson(Map<String, dynamic> json) {
  return _TokenUsage.fromJson(json);
}

/// @nodoc
mixin _$TokenUsage {
  int? get promptTokens => throw _privateConstructorUsedError;
  int? get completionTokens => throw _privateConstructorUsedError;
  int? get totalTokens => throw _privateConstructorUsedError;

  /// Serializes this TokenUsage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenUsageCopyWith<TokenUsage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenUsageCopyWith<$Res> {
  factory $TokenUsageCopyWith(
    TokenUsage value,
    $Res Function(TokenUsage) then,
  ) = _$TokenUsageCopyWithImpl<$Res, TokenUsage>;
  @useResult
  $Res call({int? promptTokens, int? completionTokens, int? totalTokens});
}

/// @nodoc
class _$TokenUsageCopyWithImpl<$Res, $Val extends TokenUsage>
    implements $TokenUsageCopyWith<$Res> {
  _$TokenUsageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? promptTokens = freezed,
    Object? completionTokens = freezed,
    Object? totalTokens = freezed,
  }) {
    return _then(
      _value.copyWith(
            promptTokens: freezed == promptTokens
                ? _value.promptTokens
                : promptTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            completionTokens: freezed == completionTokens
                ? _value.completionTokens
                : completionTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            totalTokens: freezed == totalTokens
                ? _value.totalTokens
                : totalTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TokenUsageImplCopyWith<$Res>
    implements $TokenUsageCopyWith<$Res> {
  factory _$$TokenUsageImplCopyWith(
    _$TokenUsageImpl value,
    $Res Function(_$TokenUsageImpl) then,
  ) = __$$TokenUsageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? promptTokens, int? completionTokens, int? totalTokens});
}

/// @nodoc
class __$$TokenUsageImplCopyWithImpl<$Res>
    extends _$TokenUsageCopyWithImpl<$Res, _$TokenUsageImpl>
    implements _$$TokenUsageImplCopyWith<$Res> {
  __$$TokenUsageImplCopyWithImpl(
    _$TokenUsageImpl _value,
    $Res Function(_$TokenUsageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TokenUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? promptTokens = freezed,
    Object? completionTokens = freezed,
    Object? totalTokens = freezed,
  }) {
    return _then(
      _$TokenUsageImpl(
        promptTokens: freezed == promptTokens
            ? _value.promptTokens
            : promptTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        completionTokens: freezed == completionTokens
            ? _value.completionTokens
            : completionTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        totalTokens: freezed == totalTokens
            ? _value.totalTokens
            : totalTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenUsageImpl implements _TokenUsage {
  const _$TokenUsageImpl({
    this.promptTokens,
    this.completionTokens,
    this.totalTokens,
  });

  factory _$TokenUsageImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenUsageImplFromJson(json);

  @override
  final int? promptTokens;
  @override
  final int? completionTokens;
  @override
  final int? totalTokens;

  @override
  String toString() {
    return 'TokenUsage(promptTokens: $promptTokens, completionTokens: $completionTokens, totalTokens: $totalTokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenUsageImpl &&
            (identical(other.promptTokens, promptTokens) ||
                other.promptTokens == promptTokens) &&
            (identical(other.completionTokens, completionTokens) ||
                other.completionTokens == completionTokens) &&
            (identical(other.totalTokens, totalTokens) ||
                other.totalTokens == totalTokens));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, promptTokens, completionTokens, totalTokens);

  /// Create a copy of TokenUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenUsageImplCopyWith<_$TokenUsageImpl> get copyWith =>
      __$$TokenUsageImplCopyWithImpl<_$TokenUsageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenUsageImplToJson(this);
  }
}

abstract class _TokenUsage implements TokenUsage {
  const factory _TokenUsage({
    final int? promptTokens,
    final int? completionTokens,
    final int? totalTokens,
  }) = _$TokenUsageImpl;

  factory _TokenUsage.fromJson(Map<String, dynamic> json) =
      _$TokenUsageImpl.fromJson;

  @override
  int? get promptTokens;
  @override
  int? get completionTokens;
  @override
  int? get totalTokens;

  /// Create a copy of TokenUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenUsageImplCopyWith<_$TokenUsageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UIMessage _$UIMessageFromJson(Map<String, dynamic> json) {
  return _UIMessage.fromJson(json);
}

/// @nodoc
mixin _$UIMessage {
  String get id => throw _privateConstructorUsedError;
  MessageRole get role => throw _privateConstructorUsedError;
  List<UIMessagePart> get parts => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get finishedAt => throw _privateConstructorUsedError;
  String? get modelId => throw _privateConstructorUsedError;
  TokenUsage? get usage => throw _privateConstructorUsedError;
  String? get translation => throw _privateConstructorUsedError;

  /// Serializes this UIMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UIMessageCopyWith<UIMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UIMessageCopyWith<$Res> {
  factory $UIMessageCopyWith(UIMessage value, $Res Function(UIMessage) then) =
      _$UIMessageCopyWithImpl<$Res, UIMessage>;
  @useResult
  $Res call({
    String id,
    MessageRole role,
    List<UIMessagePart> parts,
    DateTime? createdAt,
    DateTime? finishedAt,
    String? modelId,
    TokenUsage? usage,
    String? translation,
  });

  $TokenUsageCopyWith<$Res>? get usage;
}

/// @nodoc
class _$UIMessageCopyWithImpl<$Res, $Val extends UIMessage>
    implements $UIMessageCopyWith<$Res> {
  _$UIMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? parts = null,
    Object? createdAt = freezed,
    Object? finishedAt = freezed,
    Object? modelId = freezed,
    Object? usage = freezed,
    Object? translation = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as MessageRole,
            parts: null == parts
                ? _value.parts
                : parts // ignore: cast_nullable_to_non_nullable
                      as List<UIMessagePart>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            finishedAt: freezed == finishedAt
                ? _value.finishedAt
                : finishedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            usage: freezed == usage
                ? _value.usage
                : usage // ignore: cast_nullable_to_non_nullable
                      as TokenUsage?,
            translation: freezed == translation
                ? _value.translation
                : translation // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenUsageCopyWith<$Res>? get usage {
    if (_value.usage == null) {
      return null;
    }

    return $TokenUsageCopyWith<$Res>(_value.usage!, (value) {
      return _then(_value.copyWith(usage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UIMessageImplCopyWith<$Res>
    implements $UIMessageCopyWith<$Res> {
  factory _$$UIMessageImplCopyWith(
    _$UIMessageImpl value,
    $Res Function(_$UIMessageImpl) then,
  ) = __$$UIMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    MessageRole role,
    List<UIMessagePart> parts,
    DateTime? createdAt,
    DateTime? finishedAt,
    String? modelId,
    TokenUsage? usage,
    String? translation,
  });

  @override
  $TokenUsageCopyWith<$Res>? get usage;
}

/// @nodoc
class __$$UIMessageImplCopyWithImpl<$Res>
    extends _$UIMessageCopyWithImpl<$Res, _$UIMessageImpl>
    implements _$$UIMessageImplCopyWith<$Res> {
  __$$UIMessageImplCopyWithImpl(
    _$UIMessageImpl _value,
    $Res Function(_$UIMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? parts = null,
    Object? createdAt = freezed,
    Object? finishedAt = freezed,
    Object? modelId = freezed,
    Object? usage = freezed,
    Object? translation = freezed,
  }) {
    return _then(
      _$UIMessageImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MessageRole,
        parts: null == parts
            ? _value._parts
            : parts // ignore: cast_nullable_to_non_nullable
                  as List<UIMessagePart>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        finishedAt: freezed == finishedAt
            ? _value.finishedAt
            : finishedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        usage: freezed == usage
            ? _value.usage
            : usage // ignore: cast_nullable_to_non_nullable
                  as TokenUsage?,
        translation: freezed == translation
            ? _value.translation
            : translation // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UIMessageImpl implements _UIMessage {
  const _$UIMessageImpl({
    required this.id,
    required this.role,
    required final List<UIMessagePart> parts,
    this.createdAt,
    this.finishedAt,
    this.modelId,
    this.usage,
    this.translation,
  }) : _parts = parts;

  factory _$UIMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$UIMessageImplFromJson(json);

  @override
  final String id;
  @override
  final MessageRole role;
  final List<UIMessagePart> _parts;
  @override
  List<UIMessagePart> get parts {
    if (_parts is EqualUnmodifiableListView) return _parts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_parts);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? finishedAt;
  @override
  final String? modelId;
  @override
  final TokenUsage? usage;
  @override
  final String? translation;

  @override
  String toString() {
    return 'UIMessage(id: $id, role: $role, parts: $parts, createdAt: $createdAt, finishedAt: $finishedAt, modelId: $modelId, usage: $usage, translation: $translation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UIMessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other._parts, _parts) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.usage, usage) || other.usage == usage) &&
            (identical(other.translation, translation) ||
                other.translation == translation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    role,
    const DeepCollectionEquality().hash(_parts),
    createdAt,
    finishedAt,
    modelId,
    usage,
    translation,
  );

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UIMessageImplCopyWith<_$UIMessageImpl> get copyWith =>
      __$$UIMessageImplCopyWithImpl<_$UIMessageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UIMessageImplToJson(this);
  }
}

abstract class _UIMessage implements UIMessage {
  const factory _UIMessage({
    required final String id,
    required final MessageRole role,
    required final List<UIMessagePart> parts,
    final DateTime? createdAt,
    final DateTime? finishedAt,
    final String? modelId,
    final TokenUsage? usage,
    final String? translation,
  }) = _$UIMessageImpl;

  factory _UIMessage.fromJson(Map<String, dynamic> json) =
      _$UIMessageImpl.fromJson;

  @override
  String get id;
  @override
  MessageRole get role;
  @override
  List<UIMessagePart> get parts;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get finishedAt;
  @override
  String? get modelId;
  @override
  TokenUsage? get usage;
  @override
  String? get translation;

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UIMessageImplCopyWith<_$UIMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
