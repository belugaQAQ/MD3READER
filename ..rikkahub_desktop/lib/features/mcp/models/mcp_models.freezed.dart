// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mcp_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

McpServerConfig _$McpServerConfigFromJson(Map<String, dynamic> json) {
  return _McpServerConfig.fromJson(json);
}

/// @nodoc
mixin _$McpServerConfig {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get command => throw _privateConstructorUsedError;
  List<String> get args => throw _privateConstructorUsedError;
  Map<String, String> get env => throw _privateConstructorUsedError;
  bool get autoStart => throw _privateConstructorUsedError;

  /// Serializes this McpServerConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpServerConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpServerConfigCopyWith<McpServerConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpServerConfigCopyWith<$Res> {
  factory $McpServerConfigCopyWith(
    McpServerConfig value,
    $Res Function(McpServerConfig) then,
  ) = _$McpServerConfigCopyWithImpl<$Res, McpServerConfig>;
  @useResult
  $Res call({
    String id,
    String name,
    String command,
    List<String> args,
    Map<String, String> env,
    bool autoStart,
  });
}

/// @nodoc
class _$McpServerConfigCopyWithImpl<$Res, $Val extends McpServerConfig>
    implements $McpServerConfigCopyWith<$Res> {
  _$McpServerConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpServerConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? command = null,
    Object? args = null,
    Object? env = null,
    Object? autoStart = null,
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
            command: null == command
                ? _value.command
                : command // ignore: cast_nullable_to_non_nullable
                      as String,
            args: null == args
                ? _value.args
                : args // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            env: null == env
                ? _value.env
                : env // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
            autoStart: null == autoStart
                ? _value.autoStart
                : autoStart // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpServerConfigImplCopyWith<$Res>
    implements $McpServerConfigCopyWith<$Res> {
  factory _$$McpServerConfigImplCopyWith(
    _$McpServerConfigImpl value,
    $Res Function(_$McpServerConfigImpl) then,
  ) = __$$McpServerConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String command,
    List<String> args,
    Map<String, String> env,
    bool autoStart,
  });
}

/// @nodoc
class __$$McpServerConfigImplCopyWithImpl<$Res>
    extends _$McpServerConfigCopyWithImpl<$Res, _$McpServerConfigImpl>
    implements _$$McpServerConfigImplCopyWith<$Res> {
  __$$McpServerConfigImplCopyWithImpl(
    _$McpServerConfigImpl _value,
    $Res Function(_$McpServerConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpServerConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? command = null,
    Object? args = null,
    Object? env = null,
    Object? autoStart = null,
  }) {
    return _then(
      _$McpServerConfigImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        command: null == command
            ? _value.command
            : command // ignore: cast_nullable_to_non_nullable
                  as String,
        args: null == args
            ? _value._args
            : args // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        env: null == env
            ? _value._env
            : env // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        autoStart: null == autoStart
            ? _value.autoStart
            : autoStart // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpServerConfigImpl implements _McpServerConfig {
  const _$McpServerConfigImpl({
    required this.id,
    required this.name,
    required this.command,
    final List<String> args = const [],
    final Map<String, String> env = const {},
    this.autoStart = false,
  }) : _args = args,
       _env = env;

  factory _$McpServerConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpServerConfigImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String command;
  final List<String> _args;
  @override
  @JsonKey()
  List<String> get args {
    if (_args is EqualUnmodifiableListView) return _args;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_args);
  }

  final Map<String, String> _env;
  @override
  @JsonKey()
  Map<String, String> get env {
    if (_env is EqualUnmodifiableMapView) return _env;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_env);
  }

  @override
  @JsonKey()
  final bool autoStart;

  @override
  String toString() {
    return 'McpServerConfig(id: $id, name: $name, command: $command, args: $args, env: $env, autoStart: $autoStart)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpServerConfigImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.command, command) || other.command == command) &&
            const DeepCollectionEquality().equals(other._args, _args) &&
            const DeepCollectionEquality().equals(other._env, _env) &&
            (identical(other.autoStart, autoStart) ||
                other.autoStart == autoStart));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    command,
    const DeepCollectionEquality().hash(_args),
    const DeepCollectionEquality().hash(_env),
    autoStart,
  );

  /// Create a copy of McpServerConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpServerConfigImplCopyWith<_$McpServerConfigImpl> get copyWith =>
      __$$McpServerConfigImplCopyWithImpl<_$McpServerConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$McpServerConfigImplToJson(this);
  }
}

abstract class _McpServerConfig implements McpServerConfig {
  const factory _McpServerConfig({
    required final String id,
    required final String name,
    required final String command,
    final List<String> args,
    final Map<String, String> env,
    final bool autoStart,
  }) = _$McpServerConfigImpl;

  factory _McpServerConfig.fromJson(Map<String, dynamic> json) =
      _$McpServerConfigImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get command;
  @override
  List<String> get args;
  @override
  Map<String, String> get env;
  @override
  bool get autoStart;

  /// Create a copy of McpServerConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpServerConfigImplCopyWith<_$McpServerConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

McpTool _$McpToolFromJson(Map<String, dynamic> json) {
  return _McpTool.fromJson(json);
}

/// @nodoc
mixin _$McpTool {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  Map<String, dynamic> get inputSchema => throw _privateConstructorUsedError;

  /// Serializes this McpTool to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpTool
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpToolCopyWith<McpTool> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpToolCopyWith<$Res> {
  factory $McpToolCopyWith(McpTool value, $Res Function(McpTool) then) =
      _$McpToolCopyWithImpl<$Res, McpTool>;
  @useResult
  $Res call({
    String name,
    String description,
    Map<String, dynamic> inputSchema,
  });
}

/// @nodoc
class _$McpToolCopyWithImpl<$Res, $Val extends McpTool>
    implements $McpToolCopyWith<$Res> {
  _$McpToolCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpTool
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? inputSchema = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            inputSchema: null == inputSchema
                ? _value.inputSchema
                : inputSchema // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpToolImplCopyWith<$Res> implements $McpToolCopyWith<$Res> {
  factory _$$McpToolImplCopyWith(
    _$McpToolImpl value,
    $Res Function(_$McpToolImpl) then,
  ) = __$$McpToolImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String description,
    Map<String, dynamic> inputSchema,
  });
}

/// @nodoc
class __$$McpToolImplCopyWithImpl<$Res>
    extends _$McpToolCopyWithImpl<$Res, _$McpToolImpl>
    implements _$$McpToolImplCopyWith<$Res> {
  __$$McpToolImplCopyWithImpl(
    _$McpToolImpl _value,
    $Res Function(_$McpToolImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpTool
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? inputSchema = null,
  }) {
    return _then(
      _$McpToolImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        inputSchema: null == inputSchema
            ? _value._inputSchema
            : inputSchema // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpToolImpl implements _McpTool {
  const _$McpToolImpl({
    required this.name,
    required this.description,
    final Map<String, dynamic> inputSchema = const {},
  }) : _inputSchema = inputSchema;

  factory _$McpToolImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpToolImplFromJson(json);

  @override
  final String name;
  @override
  final String description;
  final Map<String, dynamic> _inputSchema;
  @override
  @JsonKey()
  Map<String, dynamic> get inputSchema {
    if (_inputSchema is EqualUnmodifiableMapView) return _inputSchema;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_inputSchema);
  }

  @override
  String toString() {
    return 'McpTool(name: $name, description: $description, inputSchema: $inputSchema)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpToolImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._inputSchema,
              _inputSchema,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    const DeepCollectionEquality().hash(_inputSchema),
  );

  /// Create a copy of McpTool
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpToolImplCopyWith<_$McpToolImpl> get copyWith =>
      __$$McpToolImplCopyWithImpl<_$McpToolImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$McpToolImplToJson(this);
  }
}

abstract class _McpTool implements McpTool {
  const factory _McpTool({
    required final String name,
    required final String description,
    final Map<String, dynamic> inputSchema,
  }) = _$McpToolImpl;

  factory _McpTool.fromJson(Map<String, dynamic> json) = _$McpToolImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  Map<String, dynamic> get inputSchema;

  /// Create a copy of McpTool
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpToolImplCopyWith<_$McpToolImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

McpResult _$McpResultFromJson(Map<String, dynamic> json) {
  return _McpResult.fromJson(json);
}

/// @nodoc
mixin _$McpResult {
  bool get isSuccess => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  List<McpTextContent>? get textContents => throw _privateConstructorUsedError;
  List<McpImageContent>? get imageContents =>
      throw _privateConstructorUsedError;
  bool? get isErrorResponse => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this McpResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpResultCopyWith<McpResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpResultCopyWith<$Res> {
  factory $McpResultCopyWith(McpResult value, $Res Function(McpResult) then) =
      _$McpResultCopyWithImpl<$Res, McpResult>;
  @useResult
  $Res call({
    bool isSuccess,
    String? content,
    List<McpTextContent>? textContents,
    List<McpImageContent>? imageContents,
    bool? isErrorResponse,
    String? error,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$McpResultCopyWithImpl<$Res, $Val extends McpResult>
    implements $McpResultCopyWith<$Res> {
  _$McpResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSuccess = null,
    Object? content = freezed,
    Object? textContents = freezed,
    Object? imageContents = freezed,
    Object? isErrorResponse = freezed,
    Object? error = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            isSuccess: null == isSuccess
                ? _value.isSuccess
                : isSuccess // ignore: cast_nullable_to_non_nullable
                      as bool,
            content: freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String?,
            textContents: freezed == textContents
                ? _value.textContents
                : textContents // ignore: cast_nullable_to_non_nullable
                      as List<McpTextContent>?,
            imageContents: freezed == imageContents
                ? _value.imageContents
                : imageContents // ignore: cast_nullable_to_non_nullable
                      as List<McpImageContent>?,
            isErrorResponse: freezed == isErrorResponse
                ? _value.isErrorResponse
                : isErrorResponse // ignore: cast_nullable_to_non_nullable
                      as bool?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$McpResultImplCopyWith<$Res>
    implements $McpResultCopyWith<$Res> {
  factory _$$McpResultImplCopyWith(
    _$McpResultImpl value,
    $Res Function(_$McpResultImpl) then,
  ) = __$$McpResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isSuccess,
    String? content,
    List<McpTextContent>? textContents,
    List<McpImageContent>? imageContents,
    bool? isErrorResponse,
    String? error,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$McpResultImplCopyWithImpl<$Res>
    extends _$McpResultCopyWithImpl<$Res, _$McpResultImpl>
    implements _$$McpResultImplCopyWith<$Res> {
  __$$McpResultImplCopyWithImpl(
    _$McpResultImpl _value,
    $Res Function(_$McpResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSuccess = null,
    Object? content = freezed,
    Object? textContents = freezed,
    Object? imageContents = freezed,
    Object? isErrorResponse = freezed,
    Object? error = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$McpResultImpl(
        isSuccess: null == isSuccess
            ? _value.isSuccess
            : isSuccess // ignore: cast_nullable_to_non_nullable
                  as bool,
        content: freezed == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String?,
        textContents: freezed == textContents
            ? _value._textContents
            : textContents // ignore: cast_nullable_to_non_nullable
                  as List<McpTextContent>?,
        imageContents: freezed == imageContents
            ? _value._imageContents
            : imageContents // ignore: cast_nullable_to_non_nullable
                  as List<McpImageContent>?,
        isErrorResponse: freezed == isErrorResponse
            ? _value.isErrorResponse
            : isErrorResponse // ignore: cast_nullable_to_non_nullable
                  as bool?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$McpResultImpl implements _McpResult {
  const _$McpResultImpl({
    this.isSuccess = true,
    this.content,
    final List<McpTextContent>? textContents,
    final List<McpImageContent>? imageContents,
    this.isErrorResponse,
    this.error,
    final Map<String, dynamic>? metadata,
  }) : _textContents = textContents,
       _imageContents = imageContents,
       _metadata = metadata;

  factory _$McpResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpResultImplFromJson(json);

  @override
  @JsonKey()
  final bool isSuccess;
  @override
  final String? content;
  final List<McpTextContent>? _textContents;
  @override
  List<McpTextContent>? get textContents {
    final value = _textContents;
    if (value == null) return null;
    if (_textContents is EqualUnmodifiableListView) return _textContents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<McpImageContent>? _imageContents;
  @override
  List<McpImageContent>? get imageContents {
    final value = _imageContents;
    if (value == null) return null;
    if (_imageContents is EqualUnmodifiableListView) return _imageContents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? isErrorResponse;
  @override
  final String? error;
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
    return 'McpResult(isSuccess: $isSuccess, content: $content, textContents: $textContents, imageContents: $imageContents, isErrorResponse: $isErrorResponse, error: $error, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpResultImpl &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(
              other._textContents,
              _textContents,
            ) &&
            const DeepCollectionEquality().equals(
              other._imageContents,
              _imageContents,
            ) &&
            (identical(other.isErrorResponse, isErrorResponse) ||
                other.isErrorResponse == isErrorResponse) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isSuccess,
    content,
    const DeepCollectionEquality().hash(_textContents),
    const DeepCollectionEquality().hash(_imageContents),
    isErrorResponse,
    error,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of McpResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpResultImplCopyWith<_$McpResultImpl> get copyWith =>
      __$$McpResultImplCopyWithImpl<_$McpResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$McpResultImplToJson(this);
  }
}

abstract class _McpResult implements McpResult {
  const factory _McpResult({
    final bool isSuccess,
    final String? content,
    final List<McpTextContent>? textContents,
    final List<McpImageContent>? imageContents,
    final bool? isErrorResponse,
    final String? error,
    final Map<String, dynamic>? metadata,
  }) = _$McpResultImpl;

  factory _McpResult.fromJson(Map<String, dynamic> json) =
      _$McpResultImpl.fromJson;

  @override
  bool get isSuccess;
  @override
  String? get content;
  @override
  List<McpTextContent>? get textContents;
  @override
  List<McpImageContent>? get imageContents;
  @override
  bool? get isErrorResponse;
  @override
  String? get error;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of McpResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpResultImplCopyWith<_$McpResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

McpTextContent _$McpTextContentFromJson(Map<String, dynamic> json) {
  return _McpTextContent.fromJson(json);
}

/// @nodoc
mixin _$McpTextContent {
  String get type => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  /// Serializes this McpTextContent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpTextContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpTextContentCopyWith<McpTextContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpTextContentCopyWith<$Res> {
  factory $McpTextContentCopyWith(
    McpTextContent value,
    $Res Function(McpTextContent) then,
  ) = _$McpTextContentCopyWithImpl<$Res, McpTextContent>;
  @useResult
  $Res call({String type, String text});
}

/// @nodoc
class _$McpTextContentCopyWithImpl<$Res, $Val extends McpTextContent>
    implements $McpTextContentCopyWith<$Res> {
  _$McpTextContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpTextContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? text = null}) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpTextContentImplCopyWith<$Res>
    implements $McpTextContentCopyWith<$Res> {
  factory _$$McpTextContentImplCopyWith(
    _$McpTextContentImpl value,
    $Res Function(_$McpTextContentImpl) then,
  ) = __$$McpTextContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String type, String text});
}

/// @nodoc
class __$$McpTextContentImplCopyWithImpl<$Res>
    extends _$McpTextContentCopyWithImpl<$Res, _$McpTextContentImpl>
    implements _$$McpTextContentImplCopyWith<$Res> {
  __$$McpTextContentImplCopyWithImpl(
    _$McpTextContentImpl _value,
    $Res Function(_$McpTextContentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpTextContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? text = null}) {
    return _then(
      _$McpTextContentImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$McpTextContentImpl implements _McpTextContent {
  const _$McpTextContentImpl({required this.type, required this.text});

  factory _$McpTextContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpTextContentImplFromJson(json);

  @override
  final String type;
  @override
  final String text;

  @override
  String toString() {
    return 'McpTextContent(type: $type, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpTextContentImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, text);

  /// Create a copy of McpTextContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpTextContentImplCopyWith<_$McpTextContentImpl> get copyWith =>
      __$$McpTextContentImplCopyWithImpl<_$McpTextContentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$McpTextContentImplToJson(this);
  }
}

abstract class _McpTextContent implements McpTextContent {
  const factory _McpTextContent({
    required final String type,
    required final String text,
  }) = _$McpTextContentImpl;

  factory _McpTextContent.fromJson(Map<String, dynamic> json) =
      _$McpTextContentImpl.fromJson;

  @override
  String get type;
  @override
  String get text;

  /// Create a copy of McpTextContent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpTextContentImplCopyWith<_$McpTextContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

McpImageContent _$McpImageContentFromJson(Map<String, dynamic> json) {
  return _McpImageContent.fromJson(json);
}

/// @nodoc
mixin _$McpImageContent {
  String get type => throw _privateConstructorUsedError;
  String get data => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;

  /// Serializes this McpImageContent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpImageContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpImageContentCopyWith<McpImageContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpImageContentCopyWith<$Res> {
  factory $McpImageContentCopyWith(
    McpImageContent value,
    $Res Function(McpImageContent) then,
  ) = _$McpImageContentCopyWithImpl<$Res, McpImageContent>;
  @useResult
  $Res call({String type, String data, String mimeType});
}

/// @nodoc
class _$McpImageContentCopyWithImpl<$Res, $Val extends McpImageContent>
    implements $McpImageContentCopyWith<$Res> {
  _$McpImageContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpImageContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? data = null,
    Object? mimeType = null,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpImageContentImplCopyWith<$Res>
    implements $McpImageContentCopyWith<$Res> {
  factory _$$McpImageContentImplCopyWith(
    _$McpImageContentImpl value,
    $Res Function(_$McpImageContentImpl) then,
  ) = __$$McpImageContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String type, String data, String mimeType});
}

/// @nodoc
class __$$McpImageContentImplCopyWithImpl<$Res>
    extends _$McpImageContentCopyWithImpl<$Res, _$McpImageContentImpl>
    implements _$$McpImageContentImplCopyWith<$Res> {
  __$$McpImageContentImplCopyWithImpl(
    _$McpImageContentImpl _value,
    $Res Function(_$McpImageContentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpImageContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? data = null,
    Object? mimeType = null,
  }) {
    return _then(
      _$McpImageContentImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpImageContentImpl implements _McpImageContent {
  const _$McpImageContentImpl({
    required this.type,
    required this.data,
    required this.mimeType,
  });

  factory _$McpImageContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpImageContentImplFromJson(json);

  @override
  final String type;
  @override
  final String data;
  @override
  final String mimeType;

  @override
  String toString() {
    return 'McpImageContent(type: $type, data: $data, mimeType: $mimeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpImageContentImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, data, mimeType);

  /// Create a copy of McpImageContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpImageContentImplCopyWith<_$McpImageContentImpl> get copyWith =>
      __$$McpImageContentImplCopyWithImpl<_$McpImageContentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$McpImageContentImplToJson(this);
  }
}

abstract class _McpImageContent implements McpImageContent {
  const factory _McpImageContent({
    required final String type,
    required final String data,
    required final String mimeType,
  }) = _$McpImageContentImpl;

  factory _McpImageContent.fromJson(Map<String, dynamic> json) =
      _$McpImageContentImpl.fromJson;

  @override
  String get type;
  @override
  String get data;
  @override
  String get mimeType;

  /// Create a copy of McpImageContent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpImageContentImplCopyWith<_$McpImageContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
