// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ContentPart _$ContentPartFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'text':
      return TextContentPart.fromJson(json);
    case 'image':
      return ImageContentPart.fromJson(json);
    case 'document':
      return DocumentContentPart.fromJson(json);
    case 'reasoning':
      return ReasoningContentPart.fromJson(json);
    case 'toolCall':
      return ToolCallContentPart.fromJson(json);
    case 'toolResult':
      return ToolResultContentPart.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'ContentPart',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$ContentPart {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Serializes this ContentPart to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentPartCopyWith<$Res> {
  factory $ContentPartCopyWith(
    ContentPart value,
    $Res Function(ContentPart) then,
  ) = _$ContentPartCopyWithImpl<$Res, ContentPart>;
}

/// @nodoc
class _$ContentPartCopyWithImpl<$Res, $Val extends ContentPart>
    implements $ContentPartCopyWith<$Res> {
  _$ContentPartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$TextContentPartImplCopyWith<$Res> {
  factory _$$TextContentPartImplCopyWith(
    _$TextContentPartImpl value,
    $Res Function(_$TextContentPartImpl) then,
  ) = __$$TextContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text});
}

/// @nodoc
class __$$TextContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$TextContentPartImpl>
    implements _$$TextContentPartImplCopyWith<$Res> {
  __$$TextContentPartImplCopyWithImpl(
    _$TextContentPartImpl _value,
    $Res Function(_$TextContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null}) {
    return _then(
      _$TextContentPartImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TextContentPartImpl implements TextContentPart {
  const _$TextContentPartImpl({required this.text, final String? $type})
    : $type = $type ?? 'text';

  factory _$TextContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$TextContentPartImplFromJson(json);

  @override
  final String text;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.text(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TextContentPartImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TextContentPartImplCopyWith<_$TextContentPartImpl> get copyWith =>
      __$$TextContentPartImplCopyWithImpl<_$TextContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return text(this.text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return text?.call(this.text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this.text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return text(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return text?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$TextContentPartImplToJson(this);
  }
}

abstract class TextContentPart implements ContentPart {
  const factory TextContentPart({required final String text}) =
      _$TextContentPartImpl;

  factory TextContentPart.fromJson(Map<String, dynamic> json) =
      _$TextContentPartImpl.fromJson;

  String get text;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TextContentPartImplCopyWith<_$TextContentPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ImageContentPartImplCopyWith<$Res> {
  factory _$$ImageContentPartImplCopyWith(
    _$ImageContentPartImpl value,
    $Res Function(_$ImageContentPartImpl) then,
  ) = __$$ImageContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String url, String? mimeType});
}

/// @nodoc
class __$$ImageContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$ImageContentPartImpl>
    implements _$$ImageContentPartImplCopyWith<$Res> {
  __$$ImageContentPartImplCopyWithImpl(
    _$ImageContentPartImpl _value,
    $Res Function(_$ImageContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null, Object? mimeType = freezed}) {
    return _then(
      _$ImageContentPartImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$ImageContentPartImpl implements ImageContentPart {
  const _$ImageContentPartImpl({
    required this.url,
    this.mimeType,
    final String? $type,
  }) : $type = $type ?? 'image';

  factory _$ImageContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImageContentPartImplFromJson(json);

  @override
  final String url;
  @override
  final String? mimeType;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.image(url: $url, mimeType: $mimeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageContentPartImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url, mimeType);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageContentPartImplCopyWith<_$ImageContentPartImpl> get copyWith =>
      __$$ImageContentPartImplCopyWithImpl<_$ImageContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return image(url, mimeType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return image?.call(url, mimeType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(url, mimeType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return image(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return image?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ImageContentPartImplToJson(this);
  }
}

abstract class ImageContentPart implements ContentPart {
  const factory ImageContentPart({
    required final String url,
    final String? mimeType,
  }) = _$ImageContentPartImpl;

  factory ImageContentPart.fromJson(Map<String, dynamic> json) =
      _$ImageContentPartImpl.fromJson;

  String get url;
  String? get mimeType;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageContentPartImplCopyWith<_$ImageContentPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DocumentContentPartImplCopyWith<$Res> {
  factory _$$DocumentContentPartImplCopyWith(
    _$DocumentContentPartImpl value,
    $Res Function(_$DocumentContentPartImpl) then,
  ) = __$$DocumentContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String filename, String content});
}

/// @nodoc
class __$$DocumentContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$DocumentContentPartImpl>
    implements _$$DocumentContentPartImplCopyWith<$Res> {
  __$$DocumentContentPartImplCopyWithImpl(
    _$DocumentContentPartImpl _value,
    $Res Function(_$DocumentContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filename = null, Object? content = null}) {
    return _then(
      _$DocumentContentPartImpl(
        filename: null == filename
            ? _value.filename
            : filename // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$DocumentContentPartImpl implements DocumentContentPart {
  const _$DocumentContentPartImpl({
    required this.filename,
    required this.content,
    final String? $type,
  }) : $type = $type ?? 'document';

  factory _$DocumentContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentContentPartImplFromJson(json);

  @override
  final String filename;
  @override
  final String content;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.document(filename: $filename, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentContentPartImpl &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, filename, content);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentContentPartImplCopyWith<_$DocumentContentPartImpl> get copyWith =>
      __$$DocumentContentPartImplCopyWithImpl<_$DocumentContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return document(filename, content);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return document?.call(filename, content);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (document != null) {
      return document(filename, content);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return document(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return document?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (document != null) {
      return document(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentContentPartImplToJson(this);
  }
}

abstract class DocumentContentPart implements ContentPart {
  const factory DocumentContentPart({
    required final String filename,
    required final String content,
  }) = _$DocumentContentPartImpl;

  factory DocumentContentPart.fromJson(Map<String, dynamic> json) =
      _$DocumentContentPartImpl.fromJson;

  String get filename;
  String get content;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentContentPartImplCopyWith<_$DocumentContentPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReasoningContentPartImplCopyWith<$Res> {
  factory _$$ReasoningContentPartImplCopyWith(
    _$ReasoningContentPartImpl value,
    $Res Function(_$ReasoningContentPartImpl) then,
  ) = __$$ReasoningContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text});
}

/// @nodoc
class __$$ReasoningContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$ReasoningContentPartImpl>
    implements _$$ReasoningContentPartImplCopyWith<$Res> {
  __$$ReasoningContentPartImplCopyWithImpl(
    _$ReasoningContentPartImpl _value,
    $Res Function(_$ReasoningContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? text = null}) {
    return _then(
      _$ReasoningContentPartImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReasoningContentPartImpl implements ReasoningContentPart {
  const _$ReasoningContentPartImpl({required this.text, final String? $type})
    : $type = $type ?? 'reasoning';

  factory _$ReasoningContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReasoningContentPartImplFromJson(json);

  @override
  final String text;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.reasoning(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReasoningContentPartImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReasoningContentPartImplCopyWith<_$ReasoningContentPartImpl>
  get copyWith =>
      __$$ReasoningContentPartImplCopyWithImpl<_$ReasoningContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return reasoning(this.text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return reasoning?.call(this.text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (reasoning != null) {
      return reasoning(this.text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return reasoning(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return reasoning?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (reasoning != null) {
      return reasoning(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ReasoningContentPartImplToJson(this);
  }
}

abstract class ReasoningContentPart implements ContentPart {
  const factory ReasoningContentPart({required final String text}) =
      _$ReasoningContentPartImpl;

  factory ReasoningContentPart.fromJson(Map<String, dynamic> json) =
      _$ReasoningContentPartImpl.fromJson;

  String get text;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReasoningContentPartImplCopyWith<_$ReasoningContentPartImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolCallContentPartImplCopyWith<$Res> {
  factory _$$ToolCallContentPartImplCopyWith(
    _$ToolCallContentPartImpl value,
    $Res Function(_$ToolCallContentPartImpl) then,
  ) = __$$ToolCallContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id, String name, Map<String, dynamic> arguments});
}

/// @nodoc
class __$$ToolCallContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$ToolCallContentPartImpl>
    implements _$$ToolCallContentPartImplCopyWith<$Res> {
  __$$ToolCallContentPartImplCopyWithImpl(
    _$ToolCallContentPartImpl _value,
    $Res Function(_$ToolCallContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? arguments = null,
  }) {
    return _then(
      _$ToolCallContentPartImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        arguments: null == arguments
            ? _value._arguments
            : arguments // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ToolCallContentPartImpl implements ToolCallContentPart {
  const _$ToolCallContentPartImpl({
    required this.id,
    required this.name,
    required final Map<String, dynamic> arguments,
    final String? $type,
  }) : _arguments = arguments,
       $type = $type ?? 'toolCall';

  factory _$ToolCallContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ToolCallContentPartImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  final Map<String, dynamic> _arguments;
  @override
  Map<String, dynamic> get arguments {
    if (_arguments is EqualUnmodifiableMapView) return _arguments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_arguments);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.toolCall(id: $id, name: $name, arguments: $arguments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolCallContentPartImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(
              other._arguments,
              _arguments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_arguments),
  );

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolCallContentPartImplCopyWith<_$ToolCallContentPartImpl> get copyWith =>
      __$$ToolCallContentPartImplCopyWithImpl<_$ToolCallContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return toolCall(id, name, arguments);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return toolCall?.call(id, name, arguments);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (toolCall != null) {
      return toolCall(id, name, arguments);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return toolCall(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return toolCall?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (toolCall != null) {
      return toolCall(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ToolCallContentPartImplToJson(this);
  }
}

abstract class ToolCallContentPart implements ContentPart {
  const factory ToolCallContentPart({
    required final String id,
    required final String name,
    required final Map<String, dynamic> arguments,
  }) = _$ToolCallContentPartImpl;

  factory ToolCallContentPart.fromJson(Map<String, dynamic> json) =
      _$ToolCallContentPartImpl.fromJson;

  String get id;
  String get name;
  Map<String, dynamic> get arguments;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolCallContentPartImplCopyWith<_$ToolCallContentPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToolResultContentPartImplCopyWith<$Res> {
  factory _$$ToolResultContentPartImplCopyWith(
    _$ToolResultContentPartImpl value,
    $Res Function(_$ToolResultContentPartImpl) then,
  ) = __$$ToolResultContentPartImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String toolCallId, String content, bool isError});
}

/// @nodoc
class __$$ToolResultContentPartImplCopyWithImpl<$Res>
    extends _$ContentPartCopyWithImpl<$Res, _$ToolResultContentPartImpl>
    implements _$$ToolResultContentPartImplCopyWith<$Res> {
  __$$ToolResultContentPartImplCopyWithImpl(
    _$ToolResultContentPartImpl _value,
    $Res Function(_$ToolResultContentPartImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toolCallId = null,
    Object? content = null,
    Object? isError = null,
  }) {
    return _then(
      _$ToolResultContentPartImpl(
        toolCallId: null == toolCallId
            ? _value.toolCallId
            : toolCallId // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        isError: null == isError
            ? _value.isError
            : isError // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ToolResultContentPartImpl implements ToolResultContentPart {
  const _$ToolResultContentPartImpl({
    required this.toolCallId,
    required this.content,
    this.isError = false,
    final String? $type,
  }) : $type = $type ?? 'toolResult';

  factory _$ToolResultContentPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$ToolResultContentPartImplFromJson(json);

  @override
  final String toolCallId;
  @override
  final String content;
  @override
  @JsonKey()
  final bool isError;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ContentPart.toolResult(toolCallId: $toolCallId, content: $content, isError: $isError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ToolResultContentPartImpl &&
            (identical(other.toolCallId, toolCallId) ||
                other.toolCallId == toolCallId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.isError, isError) || other.isError == isError));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, toolCallId, content, isError);

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ToolResultContentPartImplCopyWith<_$ToolResultContentPartImpl>
  get copyWith =>
      __$$ToolResultContentPartImplCopyWithImpl<_$ToolResultContentPartImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String text) text,
    required TResult Function(String url, String? mimeType) image,
    required TResult Function(String filename, String content) document,
    required TResult Function(String text) reasoning,
    required TResult Function(
      String id,
      String name,
      Map<String, dynamic> arguments,
    )
    toolCall,
    required TResult Function(String toolCallId, String content, bool isError)
    toolResult,
  }) {
    return toolResult(toolCallId, content, isError);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String text)? text,
    TResult? Function(String url, String? mimeType)? image,
    TResult? Function(String filename, String content)? document,
    TResult? Function(String text)? reasoning,
    TResult? Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult? Function(String toolCallId, String content, bool isError)?
    toolResult,
  }) {
    return toolResult?.call(toolCallId, content, isError);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String text)? text,
    TResult Function(String url, String? mimeType)? image,
    TResult Function(String filename, String content)? document,
    TResult Function(String text)? reasoning,
    TResult Function(String id, String name, Map<String, dynamic> arguments)?
    toolCall,
    TResult Function(String toolCallId, String content, bool isError)?
    toolResult,
    required TResult orElse(),
  }) {
    if (toolResult != null) {
      return toolResult(toolCallId, content, isError);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(TextContentPart value) text,
    required TResult Function(ImageContentPart value) image,
    required TResult Function(DocumentContentPart value) document,
    required TResult Function(ReasoningContentPart value) reasoning,
    required TResult Function(ToolCallContentPart value) toolCall,
    required TResult Function(ToolResultContentPart value) toolResult,
  }) {
    return toolResult(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(TextContentPart value)? text,
    TResult? Function(ImageContentPart value)? image,
    TResult? Function(DocumentContentPart value)? document,
    TResult? Function(ReasoningContentPart value)? reasoning,
    TResult? Function(ToolCallContentPart value)? toolCall,
    TResult? Function(ToolResultContentPart value)? toolResult,
  }) {
    return toolResult?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(TextContentPart value)? text,
    TResult Function(ImageContentPart value)? image,
    TResult Function(DocumentContentPart value)? document,
    TResult Function(ReasoningContentPart value)? reasoning,
    TResult Function(ToolCallContentPart value)? toolCall,
    TResult Function(ToolResultContentPart value)? toolResult,
    required TResult orElse(),
  }) {
    if (toolResult != null) {
      return toolResult(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ToolResultContentPartImplToJson(this);
  }
}

abstract class ToolResultContentPart implements ContentPart {
  const factory ToolResultContentPart({
    required final String toolCallId,
    required final String content,
    final bool isError,
  }) = _$ToolResultContentPartImpl;

  factory ToolResultContentPart.fromJson(Map<String, dynamic> json) =
      _$ToolResultContentPartImpl.fromJson;

  String get toolCallId;
  String get content;
  bool get isError;

  /// Create a copy of ContentPart
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ToolResultContentPartImplCopyWith<_$ToolResultContentPartImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UIMessage _$UIMessageFromJson(Map<String, dynamic> json) {
  return _UIMessage.fromJson(json);
}

/// @nodoc
mixin _$UIMessage {
  String get id => throw _privateConstructorUsedError;
  MessageRole get role => throw _privateConstructorUsedError;
  List<ContentPart> get content => throw _privateConstructorUsedError;
  String? get modelId => throw _privateConstructorUsedError;
  int? get inputTokens => throw _privateConstructorUsedError;
  int? get outputTokens => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  Map<String, dynamic>? get annotations => throw _privateConstructorUsedError;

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
    List<ContentPart> content,
    String? modelId,
    int? inputTokens,
    int? outputTokens,
    DateTime? createdAt,
    Map<String, dynamic>? annotations,
  });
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
    Object? content = null,
    Object? modelId = freezed,
    Object? inputTokens = freezed,
    Object? outputTokens = freezed,
    Object? createdAt = freezed,
    Object? annotations = freezed,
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
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as List<ContentPart>,
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            inputTokens: freezed == inputTokens
                ? _value.inputTokens
                : inputTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            outputTokens: freezed == outputTokens
                ? _value.outputTokens
                : outputTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            annotations: freezed == annotations
                ? _value.annotations
                : annotations // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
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
    List<ContentPart> content,
    String? modelId,
    int? inputTokens,
    int? outputTokens,
    DateTime? createdAt,
    Map<String, dynamic>? annotations,
  });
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
    Object? content = null,
    Object? modelId = freezed,
    Object? inputTokens = freezed,
    Object? outputTokens = freezed,
    Object? createdAt = freezed,
    Object? annotations = freezed,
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
        content: null == content
            ? _value._content
            : content // ignore: cast_nullable_to_non_nullable
                  as List<ContentPart>,
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        inputTokens: freezed == inputTokens
            ? _value.inputTokens
            : inputTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        outputTokens: freezed == outputTokens
            ? _value.outputTokens
            : outputTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        annotations: freezed == annotations
            ? _value._annotations
            : annotations // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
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
    required final List<ContentPart> content,
    this.modelId,
    this.inputTokens,
    this.outputTokens,
    this.createdAt,
    final Map<String, dynamic>? annotations,
  }) : _content = content,
       _annotations = annotations;

  factory _$UIMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$UIMessageImplFromJson(json);

  @override
  final String id;
  @override
  final MessageRole role;
  final List<ContentPart> _content;
  @override
  List<ContentPart> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  final String? modelId;
  @override
  final int? inputTokens;
  @override
  final int? outputTokens;
  @override
  final DateTime? createdAt;
  final Map<String, dynamic>? _annotations;
  @override
  Map<String, dynamic>? get annotations {
    final value = _annotations;
    if (value == null) return null;
    if (_annotations is EqualUnmodifiableMapView) return _annotations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'UIMessage(id: $id, role: $role, content: $content, modelId: $modelId, inputTokens: $inputTokens, outputTokens: $outputTokens, createdAt: $createdAt, annotations: $annotations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UIMessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.inputTokens, inputTokens) ||
                other.inputTokens == inputTokens) &&
            (identical(other.outputTokens, outputTokens) ||
                other.outputTokens == outputTokens) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(
              other._annotations,
              _annotations,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    role,
    const DeepCollectionEquality().hash(_content),
    modelId,
    inputTokens,
    outputTokens,
    createdAt,
    const DeepCollectionEquality().hash(_annotations),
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
    required final List<ContentPart> content,
    final String? modelId,
    final int? inputTokens,
    final int? outputTokens,
    final DateTime? createdAt,
    final Map<String, dynamic>? annotations,
  }) = _$UIMessageImpl;

  factory _UIMessage.fromJson(Map<String, dynamic> json) =
      _$UIMessageImpl.fromJson;

  @override
  String get id;
  @override
  MessageRole get role;
  @override
  List<ContentPart> get content;
  @override
  String? get modelId;
  @override
  int? get inputTokens;
  @override
  int? get outputTokens;
  @override
  DateTime? get createdAt;
  @override
  Map<String, dynamic>? get annotations;

  /// Create a copy of UIMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UIMessageImplCopyWith<_$UIMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
