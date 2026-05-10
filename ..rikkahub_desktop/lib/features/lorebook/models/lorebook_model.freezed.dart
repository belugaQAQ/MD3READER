// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lorebook_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LorebookEntry _$LorebookEntryFromJson(Map<String, dynamic> json) {
  return _LorebookEntry.fromJson(json);
}

/// @nodoc
mixin _$LorebookEntry {
  String get id => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<String> get keywords => throw _privateConstructorUsedError;
  String? get regexPattern => throw _privateConstructorUsedError;
  bool get useRegex => throw _privateConstructorUsedError;
  InjectionPosition get position => throw _privateConstructorUsedError;
  int? get depth => throw _privateConstructorUsedError;
  int get priority => throw _privateConstructorUsedError;
  int get scanDepth => throw _privateConstructorUsedError;
  bool get caseSensitive => throw _privateConstructorUsedError;
  bool get alwaysActive => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;

  /// Serializes this LorebookEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LorebookEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LorebookEntryCopyWith<LorebookEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LorebookEntryCopyWith<$Res> {
  factory $LorebookEntryCopyWith(
    LorebookEntry value,
    $Res Function(LorebookEntry) then,
  ) = _$LorebookEntryCopyWithImpl<$Res, LorebookEntry>;
  @useResult
  $Res call({
    String id,
    String content,
    List<String> keywords,
    String? regexPattern,
    bool useRegex,
    InjectionPosition position,
    int? depth,
    int priority,
    int scanDepth,
    bool caseSensitive,
    bool alwaysActive,
    DateTime? createdAt,
    String? comment,
  });
}

/// @nodoc
class _$LorebookEntryCopyWithImpl<$Res, $Val extends LorebookEntry>
    implements $LorebookEntryCopyWith<$Res> {
  _$LorebookEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LorebookEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? keywords = null,
    Object? regexPattern = freezed,
    Object? useRegex = null,
    Object? position = null,
    Object? depth = freezed,
    Object? priority = null,
    Object? scanDepth = null,
    Object? caseSensitive = null,
    Object? alwaysActive = null,
    Object? createdAt = freezed,
    Object? comment = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            keywords: null == keywords
                ? _value.keywords
                : keywords // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            regexPattern: freezed == regexPattern
                ? _value.regexPattern
                : regexPattern // ignore: cast_nullable_to_non_nullable
                      as String?,
            useRegex: null == useRegex
                ? _value.useRegex
                : useRegex // ignore: cast_nullable_to_non_nullable
                      as bool,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as InjectionPosition,
            depth: freezed == depth
                ? _value.depth
                : depth // ignore: cast_nullable_to_non_nullable
                      as int?,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as int,
            scanDepth: null == scanDepth
                ? _value.scanDepth
                : scanDepth // ignore: cast_nullable_to_non_nullable
                      as int,
            caseSensitive: null == caseSensitive
                ? _value.caseSensitive
                : caseSensitive // ignore: cast_nullable_to_non_nullable
                      as bool,
            alwaysActive: null == alwaysActive
                ? _value.alwaysActive
                : alwaysActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LorebookEntryImplCopyWith<$Res>
    implements $LorebookEntryCopyWith<$Res> {
  factory _$$LorebookEntryImplCopyWith(
    _$LorebookEntryImpl value,
    $Res Function(_$LorebookEntryImpl) then,
  ) = __$$LorebookEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String content,
    List<String> keywords,
    String? regexPattern,
    bool useRegex,
    InjectionPosition position,
    int? depth,
    int priority,
    int scanDepth,
    bool caseSensitive,
    bool alwaysActive,
    DateTime? createdAt,
    String? comment,
  });
}

/// @nodoc
class __$$LorebookEntryImplCopyWithImpl<$Res>
    extends _$LorebookEntryCopyWithImpl<$Res, _$LorebookEntryImpl>
    implements _$$LorebookEntryImplCopyWith<$Res> {
  __$$LorebookEntryImplCopyWithImpl(
    _$LorebookEntryImpl _value,
    $Res Function(_$LorebookEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LorebookEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? keywords = null,
    Object? regexPattern = freezed,
    Object? useRegex = null,
    Object? position = null,
    Object? depth = freezed,
    Object? priority = null,
    Object? scanDepth = null,
    Object? caseSensitive = null,
    Object? alwaysActive = null,
    Object? createdAt = freezed,
    Object? comment = freezed,
  }) {
    return _then(
      _$LorebookEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        keywords: null == keywords
            ? _value._keywords
            : keywords // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        regexPattern: freezed == regexPattern
            ? _value.regexPattern
            : regexPattern // ignore: cast_nullable_to_non_nullable
                  as String?,
        useRegex: null == useRegex
            ? _value.useRegex
            : useRegex // ignore: cast_nullable_to_non_nullable
                  as bool,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as InjectionPosition,
        depth: freezed == depth
            ? _value.depth
            : depth // ignore: cast_nullable_to_non_nullable
                  as int?,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as int,
        scanDepth: null == scanDepth
            ? _value.scanDepth
            : scanDepth // ignore: cast_nullable_to_non_nullable
                  as int,
        caseSensitive: null == caseSensitive
            ? _value.caseSensitive
            : caseSensitive // ignore: cast_nullable_to_non_nullable
                  as bool,
        alwaysActive: null == alwaysActive
            ? _value.alwaysActive
            : alwaysActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LorebookEntryImpl implements _LorebookEntry {
  const _$LorebookEntryImpl({
    required this.id,
    required this.content,
    final List<String> keywords = const [],
    this.regexPattern,
    this.useRegex = false,
    this.position = InjectionPosition.topOfChat,
    this.depth,
    this.priority = 0,
    this.scanDepth = 100,
    this.caseSensitive = true,
    this.alwaysActive = false,
    this.createdAt,
    this.comment,
  }) : _keywords = keywords;

  factory _$LorebookEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LorebookEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String content;
  final List<String> _keywords;
  @override
  @JsonKey()
  List<String> get keywords {
    if (_keywords is EqualUnmodifiableListView) return _keywords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_keywords);
  }

  @override
  final String? regexPattern;
  @override
  @JsonKey()
  final bool useRegex;
  @override
  @JsonKey()
  final InjectionPosition position;
  @override
  final int? depth;
  @override
  @JsonKey()
  final int priority;
  @override
  @JsonKey()
  final int scanDepth;
  @override
  @JsonKey()
  final bool caseSensitive;
  @override
  @JsonKey()
  final bool alwaysActive;
  @override
  final DateTime? createdAt;
  @override
  final String? comment;

  @override
  String toString() {
    return 'LorebookEntry(id: $id, content: $content, keywords: $keywords, regexPattern: $regexPattern, useRegex: $useRegex, position: $position, depth: $depth, priority: $priority, scanDepth: $scanDepth, caseSensitive: $caseSensitive, alwaysActive: $alwaysActive, createdAt: $createdAt, comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LorebookEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._keywords, _keywords) &&
            (identical(other.regexPattern, regexPattern) ||
                other.regexPattern == regexPattern) &&
            (identical(other.useRegex, useRegex) ||
                other.useRegex == useRegex) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.depth, depth) || other.depth == depth) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.scanDepth, scanDepth) ||
                other.scanDepth == scanDepth) &&
            (identical(other.caseSensitive, caseSensitive) ||
                other.caseSensitive == caseSensitive) &&
            (identical(other.alwaysActive, alwaysActive) ||
                other.alwaysActive == alwaysActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    content,
    const DeepCollectionEquality().hash(_keywords),
    regexPattern,
    useRegex,
    position,
    depth,
    priority,
    scanDepth,
    caseSensitive,
    alwaysActive,
    createdAt,
    comment,
  );

  /// Create a copy of LorebookEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LorebookEntryImplCopyWith<_$LorebookEntryImpl> get copyWith =>
      __$$LorebookEntryImplCopyWithImpl<_$LorebookEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LorebookEntryImplToJson(this);
  }
}

abstract class _LorebookEntry implements LorebookEntry {
  const factory _LorebookEntry({
    required final String id,
    required final String content,
    final List<String> keywords,
    final String? regexPattern,
    final bool useRegex,
    final InjectionPosition position,
    final int? depth,
    final int priority,
    final int scanDepth,
    final bool caseSensitive,
    final bool alwaysActive,
    final DateTime? createdAt,
    final String? comment,
  }) = _$LorebookEntryImpl;

  factory _LorebookEntry.fromJson(Map<String, dynamic> json) =
      _$LorebookEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get content;
  @override
  List<String> get keywords;
  @override
  String? get regexPattern;
  @override
  bool get useRegex;
  @override
  InjectionPosition get position;
  @override
  int? get depth;
  @override
  int get priority;
  @override
  int get scanDepth;
  @override
  bool get caseSensitive;
  @override
  bool get alwaysActive;
  @override
  DateTime? get createdAt;
  @override
  String? get comment;

  /// Create a copy of LorebookEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LorebookEntryImplCopyWith<_$LorebookEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Lorebook _$LorebookFromJson(Map<String, dynamic> json) {
  return _Lorebook.fromJson(json);
}

/// @nodoc
mixin _$Lorebook {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<LorebookEntry> get entries => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Lorebook to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Lorebook
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LorebookCopyWith<Lorebook> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LorebookCopyWith<$Res> {
  factory $LorebookCopyWith(Lorebook value, $Res Function(Lorebook) then) =
      _$LorebookCopyWithImpl<$Res, Lorebook>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    List<LorebookEntry> entries,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$LorebookCopyWithImpl<$Res, $Val extends Lorebook>
    implements $LorebookCopyWith<$Res> {
  _$LorebookCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Lorebook
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? entries = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<LorebookEntry>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LorebookImplCopyWith<$Res>
    implements $LorebookCopyWith<$Res> {
  factory _$$LorebookImplCopyWith(
    _$LorebookImpl value,
    $Res Function(_$LorebookImpl) then,
  ) = __$$LorebookImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    List<LorebookEntry> entries,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$LorebookImplCopyWithImpl<$Res>
    extends _$LorebookCopyWithImpl<$Res, _$LorebookImpl>
    implements _$$LorebookImplCopyWith<$Res> {
  __$$LorebookImplCopyWithImpl(
    _$LorebookImpl _value,
    $Res Function(_$LorebookImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Lorebook
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? entries = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$LorebookImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<LorebookEntry>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LorebookImpl implements _Lorebook {
  const _$LorebookImpl({
    required this.id,
    required this.name,
    this.description,
    final List<LorebookEntry> entries = const [],
    this.createdAt,
    this.updatedAt,
  }) : _entries = entries;

  factory _$LorebookImpl.fromJson(Map<String, dynamic> json) =>
      _$$LorebookImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  final List<LorebookEntry> _entries;
  @override
  @JsonKey()
  List<LorebookEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Lorebook(id: $id, name: $name, description: $description, entries: $entries, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LorebookImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    const DeepCollectionEquality().hash(_entries),
    createdAt,
    updatedAt,
  );

  /// Create a copy of Lorebook
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LorebookImplCopyWith<_$LorebookImpl> get copyWith =>
      __$$LorebookImplCopyWithImpl<_$LorebookImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LorebookImplToJson(this);
  }
}

abstract class _Lorebook implements Lorebook {
  const factory _Lorebook({
    required final String id,
    required final String name,
    final String? description,
    final List<LorebookEntry> entries,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$LorebookImpl;

  factory _Lorebook.fromJson(Map<String, dynamic> json) =
      _$LorebookImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  List<LorebookEntry> get entries;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Lorebook
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LorebookImplCopyWith<_$LorebookImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
