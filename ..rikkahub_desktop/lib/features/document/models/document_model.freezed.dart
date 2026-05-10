// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ParsedDocument _$ParsedDocumentFromJson(Map<String, dynamic> json) {
  return _ParsedDocument.fromJson(json);
}

/// @nodoc
mixin _$ParsedDocument {
  String get fileName => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;
  String get textContent => throw _privateConstructorUsedError;
  int? get pageCount => throw _privateConstructorUsedError;
  int? get wordCount => throw _privateConstructorUsedError;
  DateTime? get parsedAt => throw _privateConstructorUsedError;

  /// Serializes this ParsedDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParsedDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParsedDocumentCopyWith<ParsedDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParsedDocumentCopyWith<$Res> {
  factory $ParsedDocumentCopyWith(
    ParsedDocument value,
    $Res Function(ParsedDocument) then,
  ) = _$ParsedDocumentCopyWithImpl<$Res, ParsedDocument>;
  @useResult
  $Res call({
    String fileName,
    String mimeType,
    String textContent,
    int? pageCount,
    int? wordCount,
    DateTime? parsedAt,
  });
}

/// @nodoc
class _$ParsedDocumentCopyWithImpl<$Res, $Val extends ParsedDocument>
    implements $ParsedDocumentCopyWith<$Res> {
  _$ParsedDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParsedDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? mimeType = null,
    Object? textContent = null,
    Object? pageCount = freezed,
    Object? wordCount = freezed,
    Object? parsedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
            textContent: null == textContent
                ? _value.textContent
                : textContent // ignore: cast_nullable_to_non_nullable
                      as String,
            pageCount: freezed == pageCount
                ? _value.pageCount
                : pageCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            wordCount: freezed == wordCount
                ? _value.wordCount
                : wordCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            parsedAt: freezed == parsedAt
                ? _value.parsedAt
                : parsedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParsedDocumentImplCopyWith<$Res>
    implements $ParsedDocumentCopyWith<$Res> {
  factory _$$ParsedDocumentImplCopyWith(
    _$ParsedDocumentImpl value,
    $Res Function(_$ParsedDocumentImpl) then,
  ) = __$$ParsedDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String fileName,
    String mimeType,
    String textContent,
    int? pageCount,
    int? wordCount,
    DateTime? parsedAt,
  });
}

/// @nodoc
class __$$ParsedDocumentImplCopyWithImpl<$Res>
    extends _$ParsedDocumentCopyWithImpl<$Res, _$ParsedDocumentImpl>
    implements _$$ParsedDocumentImplCopyWith<$Res> {
  __$$ParsedDocumentImplCopyWithImpl(
    _$ParsedDocumentImpl _value,
    $Res Function(_$ParsedDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParsedDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? mimeType = null,
    Object? textContent = null,
    Object? pageCount = freezed,
    Object? wordCount = freezed,
    Object? parsedAt = freezed,
  }) {
    return _then(
      _$ParsedDocumentImpl(
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
        textContent: null == textContent
            ? _value.textContent
            : textContent // ignore: cast_nullable_to_non_nullable
                  as String,
        pageCount: freezed == pageCount
            ? _value.pageCount
            : pageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        wordCount: freezed == wordCount
            ? _value.wordCount
            : wordCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        parsedAt: freezed == parsedAt
            ? _value.parsedAt
            : parsedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParsedDocumentImpl implements _ParsedDocument {
  const _$ParsedDocumentImpl({
    required this.fileName,
    required this.mimeType,
    required this.textContent,
    this.pageCount,
    this.wordCount,
    this.parsedAt,
  });

  factory _$ParsedDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParsedDocumentImplFromJson(json);

  @override
  final String fileName;
  @override
  final String mimeType;
  @override
  final String textContent;
  @override
  final int? pageCount;
  @override
  final int? wordCount;
  @override
  final DateTime? parsedAt;

  @override
  String toString() {
    return 'ParsedDocument(fileName: $fileName, mimeType: $mimeType, textContent: $textContent, pageCount: $pageCount, wordCount: $wordCount, parsedAt: $parsedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParsedDocumentImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.textContent, textContent) ||
                other.textContent == textContent) &&
            (identical(other.pageCount, pageCount) ||
                other.pageCount == pageCount) &&
            (identical(other.wordCount, wordCount) ||
                other.wordCount == wordCount) &&
            (identical(other.parsedAt, parsedAt) ||
                other.parsedAt == parsedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fileName,
    mimeType,
    textContent,
    pageCount,
    wordCount,
    parsedAt,
  );

  /// Create a copy of ParsedDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParsedDocumentImplCopyWith<_$ParsedDocumentImpl> get copyWith =>
      __$$ParsedDocumentImplCopyWithImpl<_$ParsedDocumentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ParsedDocumentImplToJson(this);
  }
}

abstract class _ParsedDocument implements ParsedDocument {
  const factory _ParsedDocument({
    required final String fileName,
    required final String mimeType,
    required final String textContent,
    final int? pageCount,
    final int? wordCount,
    final DateTime? parsedAt,
  }) = _$ParsedDocumentImpl;

  factory _ParsedDocument.fromJson(Map<String, dynamic> json) =
      _$ParsedDocumentImpl.fromJson;

  @override
  String get fileName;
  @override
  String get mimeType;
  @override
  String get textContent;
  @override
  int? get pageCount;
  @override
  int? get wordCount;
  @override
  DateTime? get parsedAt;

  /// Create a copy of ParsedDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParsedDocumentImplCopyWith<_$ParsedDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DocumentParseError _$DocumentParseErrorFromJson(Map<String, dynamic> json) {
  return _DocumentParseError.fromJson(json);
}

/// @nodoc
mixin _$DocumentParseError {
  String get fileName => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get details => throw _privateConstructorUsedError;

  /// Serializes this DocumentParseError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentParseError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentParseErrorCopyWith<DocumentParseError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentParseErrorCopyWith<$Res> {
  factory $DocumentParseErrorCopyWith(
    DocumentParseError value,
    $Res Function(DocumentParseError) then,
  ) = _$DocumentParseErrorCopyWithImpl<$Res, DocumentParseError>;
  @useResult
  $Res call({String fileName, String message, String? details});
}

/// @nodoc
class _$DocumentParseErrorCopyWithImpl<$Res, $Val extends DocumentParseError>
    implements $DocumentParseErrorCopyWith<$Res> {
  _$DocumentParseErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentParseError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? message = null,
    Object? details = freezed,
  }) {
    return _then(
      _value.copyWith(
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            details: freezed == details
                ? _value.details
                : details // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocumentParseErrorImplCopyWith<$Res>
    implements $DocumentParseErrorCopyWith<$Res> {
  factory _$$DocumentParseErrorImplCopyWith(
    _$DocumentParseErrorImpl value,
    $Res Function(_$DocumentParseErrorImpl) then,
  ) = __$$DocumentParseErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fileName, String message, String? details});
}

/// @nodoc
class __$$DocumentParseErrorImplCopyWithImpl<$Res>
    extends _$DocumentParseErrorCopyWithImpl<$Res, _$DocumentParseErrorImpl>
    implements _$$DocumentParseErrorImplCopyWith<$Res> {
  __$$DocumentParseErrorImplCopyWithImpl(
    _$DocumentParseErrorImpl _value,
    $Res Function(_$DocumentParseErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocumentParseError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fileName = null,
    Object? message = null,
    Object? details = freezed,
  }) {
    return _then(
      _$DocumentParseErrorImpl(
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        details: freezed == details
            ? _value.details
            : details // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentParseErrorImpl implements _DocumentParseError {
  const _$DocumentParseErrorImpl({
    required this.fileName,
    required this.message,
    this.details,
  });

  factory _$DocumentParseErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentParseErrorImplFromJson(json);

  @override
  final String fileName;
  @override
  final String message;
  @override
  final String? details;

  @override
  String toString() {
    return 'DocumentParseError(fileName: $fileName, message: $message, details: $details)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentParseErrorImpl &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.details, details) || other.details == details));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fileName, message, details);

  /// Create a copy of DocumentParseError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentParseErrorImplCopyWith<_$DocumentParseErrorImpl> get copyWith =>
      __$$DocumentParseErrorImplCopyWithImpl<_$DocumentParseErrorImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentParseErrorImplToJson(this);
  }
}

abstract class _DocumentParseError implements DocumentParseError {
  const factory _DocumentParseError({
    required final String fileName,
    required final String message,
    final String? details,
  }) = _$DocumentParseErrorImpl;

  factory _DocumentParseError.fromJson(Map<String, dynamic> json) =
      _$DocumentParseErrorImpl.fromJson;

  @override
  String get fileName;
  @override
  String get message;
  @override
  String? get details;

  /// Create a copy of DocumentParseError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentParseErrorImplCopyWith<_$DocumentParseErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
