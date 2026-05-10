// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) {
  return _SearchResult.fromJson(json);
}

/// @nodoc
mixin _$SearchResult {
  List<SearchResultItem> get results => throw _privateConstructorUsedError;
  String? get query => throw _privateConstructorUsedError;
  int? get totalCount => throw _privateConstructorUsedError;
  Duration? get elapsedTime => throw _privateConstructorUsedError;

  /// Serializes this SearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultCopyWith<SearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultCopyWith<$Res> {
  factory $SearchResultCopyWith(
    SearchResult value,
    $Res Function(SearchResult) then,
  ) = _$SearchResultCopyWithImpl<$Res, SearchResult>;
  @useResult
  $Res call({
    List<SearchResultItem> results,
    String? query,
    int? totalCount,
    Duration? elapsedTime,
  });
}

/// @nodoc
class _$SearchResultCopyWithImpl<$Res, $Val extends SearchResult>
    implements $SearchResultCopyWith<$Res> {
  _$SearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? results = null,
    Object? query = freezed,
    Object? totalCount = freezed,
    Object? elapsedTime = freezed,
  }) {
    return _then(
      _value.copyWith(
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<SearchResultItem>,
            query: freezed == query
                ? _value.query
                : query // ignore: cast_nullable_to_non_nullable
                      as String?,
            totalCount: freezed == totalCount
                ? _value.totalCount
                : totalCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            elapsedTime: freezed == elapsedTime
                ? _value.elapsedTime
                : elapsedTime // ignore: cast_nullable_to_non_nullable
                      as Duration?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SearchResultImplCopyWith<$Res>
    implements $SearchResultCopyWith<$Res> {
  factory _$$SearchResultImplCopyWith(
    _$SearchResultImpl value,
    $Res Function(_$SearchResultImpl) then,
  ) = __$$SearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<SearchResultItem> results,
    String? query,
    int? totalCount,
    Duration? elapsedTime,
  });
}

/// @nodoc
class __$$SearchResultImplCopyWithImpl<$Res>
    extends _$SearchResultCopyWithImpl<$Res, _$SearchResultImpl>
    implements _$$SearchResultImplCopyWith<$Res> {
  __$$SearchResultImplCopyWithImpl(
    _$SearchResultImpl _value,
    $Res Function(_$SearchResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? results = null,
    Object? query = freezed,
    Object? totalCount = freezed,
    Object? elapsedTime = freezed,
  }) {
    return _then(
      _$SearchResultImpl(
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<SearchResultItem>,
        query: freezed == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalCount: freezed == totalCount
            ? _value.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        elapsedTime: freezed == elapsedTime
            ? _value.elapsedTime
            : elapsedTime // ignore: cast_nullable_to_non_nullable
                  as Duration?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchResultImpl implements _SearchResult {
  const _$SearchResultImpl({
    required final List<SearchResultItem> results,
    this.query,
    this.totalCount,
    this.elapsedTime,
  }) : _results = results;

  factory _$SearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultImplFromJson(json);

  final List<SearchResultItem> _results;
  @override
  List<SearchResultItem> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  final String? query;
  @override
  final int? totalCount;
  @override
  final Duration? elapsedTime;

  @override
  String toString() {
    return 'SearchResult(results: $results, query: $query, totalCount: $totalCount, elapsedTime: $elapsedTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultImpl &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.elapsedTime, elapsedTime) ||
                other.elapsedTime == elapsedTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_results),
    query,
    totalCount,
    elapsedTime,
  );

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      __$$SearchResultImplCopyWithImpl<_$SearchResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultImplToJson(this);
  }
}

abstract class _SearchResult implements SearchResult {
  const factory _SearchResult({
    required final List<SearchResultItem> results,
    final String? query,
    final int? totalCount,
    final Duration? elapsedTime,
  }) = _$SearchResultImpl;

  factory _SearchResult.fromJson(Map<String, dynamic> json) =
      _$SearchResultImpl.fromJson;

  @override
  List<SearchResultItem> get results;
  @override
  String? get query;
  @override
  int? get totalCount;
  @override
  Duration? get elapsedTime;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SearchResultItem _$SearchResultItemFromJson(Map<String, dynamic> json) {
  return _SearchResultItem.fromJson(json);
}

/// @nodoc
mixin _$SearchResultItem {
  String get title => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String? get snippet => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  String? get faviconUrl => throw _privateConstructorUsedError;
  DateTime? get publishedDate => throw _privateConstructorUsedError;
  double? get score => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this SearchResultItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResultItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultItemCopyWith<SearchResultItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultItemCopyWith<$Res> {
  factory $SearchResultItemCopyWith(
    SearchResultItem value,
    $Res Function(SearchResultItem) then,
  ) = _$SearchResultItemCopyWithImpl<$Res, SearchResultItem>;
  @useResult
  $Res call({
    String title,
    String url,
    String? snippet,
    String? content,
    String? faviconUrl,
    DateTime? publishedDate,
    double? score,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$SearchResultItemCopyWithImpl<$Res, $Val extends SearchResultItem>
    implements $SearchResultItemCopyWith<$Res> {
  _$SearchResultItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResultItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? url = null,
    Object? snippet = freezed,
    Object? content = freezed,
    Object? faviconUrl = freezed,
    Object? publishedDate = freezed,
    Object? score = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            snippet: freezed == snippet
                ? _value.snippet
                : snippet // ignore: cast_nullable_to_non_nullable
                      as String?,
            content: freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String?,
            faviconUrl: freezed == faviconUrl
                ? _value.faviconUrl
                : faviconUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            publishedDate: freezed == publishedDate
                ? _value.publishedDate
                : publishedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            score: freezed == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as double?,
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
abstract class _$$SearchResultItemImplCopyWith<$Res>
    implements $SearchResultItemCopyWith<$Res> {
  factory _$$SearchResultItemImplCopyWith(
    _$SearchResultItemImpl value,
    $Res Function(_$SearchResultItemImpl) then,
  ) = __$$SearchResultItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    String url,
    String? snippet,
    String? content,
    String? faviconUrl,
    DateTime? publishedDate,
    double? score,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$SearchResultItemImplCopyWithImpl<$Res>
    extends _$SearchResultItemCopyWithImpl<$Res, _$SearchResultItemImpl>
    implements _$$SearchResultItemImplCopyWith<$Res> {
  __$$SearchResultItemImplCopyWithImpl(
    _$SearchResultItemImpl _value,
    $Res Function(_$SearchResultItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? url = null,
    Object? snippet = freezed,
    Object? content = freezed,
    Object? faviconUrl = freezed,
    Object? publishedDate = freezed,
    Object? score = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$SearchResultItemImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        snippet: freezed == snippet
            ? _value.snippet
            : snippet // ignore: cast_nullable_to_non_nullable
                  as String?,
        content: freezed == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String?,
        faviconUrl: freezed == faviconUrl
            ? _value.faviconUrl
            : faviconUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        publishedDate: freezed == publishedDate
            ? _value.publishedDate
            : publishedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        score: freezed == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as double?,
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
class _$SearchResultItemImpl implements _SearchResultItem {
  const _$SearchResultItemImpl({
    required this.title,
    required this.url,
    this.snippet,
    this.content,
    this.faviconUrl,
    this.publishedDate,
    this.score,
    final Map<String, dynamic>? metadata,
  }) : _metadata = metadata;

  factory _$SearchResultItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultItemImplFromJson(json);

  @override
  final String title;
  @override
  final String url;
  @override
  final String? snippet;
  @override
  final String? content;
  @override
  final String? faviconUrl;
  @override
  final DateTime? publishedDate;
  @override
  final double? score;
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
    return 'SearchResultItem(title: $title, url: $url, snippet: $snippet, content: $content, faviconUrl: $faviconUrl, publishedDate: $publishedDate, score: $score, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultItemImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.snippet, snippet) || other.snippet == snippet) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.faviconUrl, faviconUrl) ||
                other.faviconUrl == faviconUrl) &&
            (identical(other.publishedDate, publishedDate) ||
                other.publishedDate == publishedDate) &&
            (identical(other.score, score) || other.score == score) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    url,
    snippet,
    content,
    faviconUrl,
    publishedDate,
    score,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of SearchResultItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultItemImplCopyWith<_$SearchResultItemImpl> get copyWith =>
      __$$SearchResultItemImplCopyWithImpl<_$SearchResultItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultItemImplToJson(this);
  }
}

abstract class _SearchResultItem implements SearchResultItem {
  const factory _SearchResultItem({
    required final String title,
    required final String url,
    final String? snippet,
    final String? content,
    final String? faviconUrl,
    final DateTime? publishedDate,
    final double? score,
    final Map<String, dynamic>? metadata,
  }) = _$SearchResultItemImpl;

  factory _SearchResultItem.fromJson(Map<String, dynamic> json) =
      _$SearchResultItemImpl.fromJson;

  @override
  String get title;
  @override
  String get url;
  @override
  String? get snippet;
  @override
  String? get content;
  @override
  String? get faviconUrl;
  @override
  DateTime? get publishedDate;
  @override
  double? get score;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of SearchResultItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultItemImplCopyWith<_$SearchResultItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ScrapedResult _$ScrapedResultFromJson(Map<String, dynamic> json) {
  return _ScrapedResult.fromJson(json);
}

/// @nodoc
mixin _$ScrapedResult {
  String get url => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String? get markdownContent => throw _privateConstructorUsedError;
  List<String>? get links => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;

  /// Serializes this ScrapedResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScrapedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScrapedResultCopyWith<ScrapedResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScrapedResultCopyWith<$Res> {
  factory $ScrapedResultCopyWith(
    ScrapedResult value,
    $Res Function(ScrapedResult) then,
  ) = _$ScrapedResultCopyWithImpl<$Res, ScrapedResult>;
  @useResult
  $Res call({
    String url,
    String title,
    String content,
    String? markdownContent,
    List<String>? links,
    List<String>? images,
  });
}

/// @nodoc
class _$ScrapedResultCopyWithImpl<$Res, $Val extends ScrapedResult>
    implements $ScrapedResultCopyWith<$Res> {
  _$ScrapedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScrapedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? title = null,
    Object? content = null,
    Object? markdownContent = freezed,
    Object? links = freezed,
    Object? images = freezed,
  }) {
    return _then(
      _value.copyWith(
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            markdownContent: freezed == markdownContent
                ? _value.markdownContent
                : markdownContent // ignore: cast_nullable_to_non_nullable
                      as String?,
            links: freezed == links
                ? _value.links
                : links // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            images: freezed == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScrapedResultImplCopyWith<$Res>
    implements $ScrapedResultCopyWith<$Res> {
  factory _$$ScrapedResultImplCopyWith(
    _$ScrapedResultImpl value,
    $Res Function(_$ScrapedResultImpl) then,
  ) = __$$ScrapedResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String url,
    String title,
    String content,
    String? markdownContent,
    List<String>? links,
    List<String>? images,
  });
}

/// @nodoc
class __$$ScrapedResultImplCopyWithImpl<$Res>
    extends _$ScrapedResultCopyWithImpl<$Res, _$ScrapedResultImpl>
    implements _$$ScrapedResultImplCopyWith<$Res> {
  __$$ScrapedResultImplCopyWithImpl(
    _$ScrapedResultImpl _value,
    $Res Function(_$ScrapedResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScrapedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? title = null,
    Object? content = null,
    Object? markdownContent = freezed,
    Object? links = freezed,
    Object? images = freezed,
  }) {
    return _then(
      _$ScrapedResultImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        markdownContent: freezed == markdownContent
            ? _value.markdownContent
            : markdownContent // ignore: cast_nullable_to_non_nullable
                  as String?,
        links: freezed == links
            ? _value._links
            : links // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        images: freezed == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScrapedResultImpl implements _ScrapedResult {
  const _$ScrapedResultImpl({
    required this.url,
    required this.title,
    required this.content,
    this.markdownContent,
    final List<String>? links,
    final List<String>? images,
  }) : _links = links,
       _images = images;

  factory _$ScrapedResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScrapedResultImplFromJson(json);

  @override
  final String url;
  @override
  final String title;
  @override
  final String content;
  @override
  final String? markdownContent;
  final List<String>? _links;
  @override
  List<String>? get links {
    final value = _links;
    if (value == null) return null;
    if (_links is EqualUnmodifiableListView) return _links;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _images;
  @override
  List<String>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ScrapedResult(url: $url, title: $title, content: $content, markdownContent: $markdownContent, links: $links, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScrapedResultImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.markdownContent, markdownContent) ||
                other.markdownContent == markdownContent) &&
            const DeepCollectionEquality().equals(other._links, _links) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    url,
    title,
    content,
    markdownContent,
    const DeepCollectionEquality().hash(_links),
    const DeepCollectionEquality().hash(_images),
  );

  /// Create a copy of ScrapedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScrapedResultImplCopyWith<_$ScrapedResultImpl> get copyWith =>
      __$$ScrapedResultImplCopyWithImpl<_$ScrapedResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScrapedResultImplToJson(this);
  }
}

abstract class _ScrapedResult implements ScrapedResult {
  const factory _ScrapedResult({
    required final String url,
    required final String title,
    required final String content,
    final String? markdownContent,
    final List<String>? links,
    final List<String>? images,
  }) = _$ScrapedResultImpl;

  factory _ScrapedResult.fromJson(Map<String, dynamic> json) =
      _$ScrapedResultImpl.fromJson;

  @override
  String get url;
  @override
  String get title;
  @override
  String get content;
  @override
  String? get markdownContent;
  @override
  List<String>? get links;
  @override
  List<String>? get images;

  /// Create a copy of ScrapedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScrapedResultImplCopyWith<_$ScrapedResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SearchCommonOptions _$SearchCommonOptionsFromJson(Map<String, dynamic> json) {
  return _SearchCommonOptions.fromJson(json);
}

/// @nodoc
mixin _$SearchCommonOptions {
  String get language => throw _privateConstructorUsedError;
  int get maxResults => throw _privateConstructorUsedError;
  Duration get timeout => throw _privateConstructorUsedError;
  bool? get includeImages => throw _privateConstructorUsedError;
  bool? get includeAnswer => throw _privateConstructorUsedError;

  /// Serializes this SearchCommonOptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchCommonOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchCommonOptionsCopyWith<SearchCommonOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchCommonOptionsCopyWith<$Res> {
  factory $SearchCommonOptionsCopyWith(
    SearchCommonOptions value,
    $Res Function(SearchCommonOptions) then,
  ) = _$SearchCommonOptionsCopyWithImpl<$Res, SearchCommonOptions>;
  @useResult
  $Res call({
    String language,
    int maxResults,
    Duration timeout,
    bool? includeImages,
    bool? includeAnswer,
  });
}

/// @nodoc
class _$SearchCommonOptionsCopyWithImpl<$Res, $Val extends SearchCommonOptions>
    implements $SearchCommonOptionsCopyWith<$Res> {
  _$SearchCommonOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchCommonOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? language = null,
    Object? maxResults = null,
    Object? timeout = null,
    Object? includeImages = freezed,
    Object? includeAnswer = freezed,
  }) {
    return _then(
      _value.copyWith(
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
            maxResults: null == maxResults
                ? _value.maxResults
                : maxResults // ignore: cast_nullable_to_non_nullable
                      as int,
            timeout: null == timeout
                ? _value.timeout
                : timeout // ignore: cast_nullable_to_non_nullable
                      as Duration,
            includeImages: freezed == includeImages
                ? _value.includeImages
                : includeImages // ignore: cast_nullable_to_non_nullable
                      as bool?,
            includeAnswer: freezed == includeAnswer
                ? _value.includeAnswer
                : includeAnswer // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SearchCommonOptionsImplCopyWith<$Res>
    implements $SearchCommonOptionsCopyWith<$Res> {
  factory _$$SearchCommonOptionsImplCopyWith(
    _$SearchCommonOptionsImpl value,
    $Res Function(_$SearchCommonOptionsImpl) then,
  ) = __$$SearchCommonOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String language,
    int maxResults,
    Duration timeout,
    bool? includeImages,
    bool? includeAnswer,
  });
}

/// @nodoc
class __$$SearchCommonOptionsImplCopyWithImpl<$Res>
    extends _$SearchCommonOptionsCopyWithImpl<$Res, _$SearchCommonOptionsImpl>
    implements _$$SearchCommonOptionsImplCopyWith<$Res> {
  __$$SearchCommonOptionsImplCopyWithImpl(
    _$SearchCommonOptionsImpl _value,
    $Res Function(_$SearchCommonOptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchCommonOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? language = null,
    Object? maxResults = null,
    Object? timeout = null,
    Object? includeImages = freezed,
    Object? includeAnswer = freezed,
  }) {
    return _then(
      _$SearchCommonOptionsImpl(
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
        maxResults: null == maxResults
            ? _value.maxResults
            : maxResults // ignore: cast_nullable_to_non_nullable
                  as int,
        timeout: null == timeout
            ? _value.timeout
            : timeout // ignore: cast_nullable_to_non_nullable
                  as Duration,
        includeImages: freezed == includeImages
            ? _value.includeImages
            : includeImages // ignore: cast_nullable_to_non_nullable
                  as bool?,
        includeAnswer: freezed == includeAnswer
            ? _value.includeAnswer
            : includeAnswer // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchCommonOptionsImpl implements _SearchCommonOptions {
  const _$SearchCommonOptionsImpl({
    this.language = 'en',
    this.maxResults = 10,
    this.timeout = const Duration(seconds: 30),
    this.includeImages,
    this.includeAnswer,
  });

  factory _$SearchCommonOptionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchCommonOptionsImplFromJson(json);

  @override
  @JsonKey()
  final String language;
  @override
  @JsonKey()
  final int maxResults;
  @override
  @JsonKey()
  final Duration timeout;
  @override
  final bool? includeImages;
  @override
  final bool? includeAnswer;

  @override
  String toString() {
    return 'SearchCommonOptions(language: $language, maxResults: $maxResults, timeout: $timeout, includeImages: $includeImages, includeAnswer: $includeAnswer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchCommonOptionsImpl &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.maxResults, maxResults) ||
                other.maxResults == maxResults) &&
            (identical(other.timeout, timeout) || other.timeout == timeout) &&
            (identical(other.includeImages, includeImages) ||
                other.includeImages == includeImages) &&
            (identical(other.includeAnswer, includeAnswer) ||
                other.includeAnswer == includeAnswer));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    language,
    maxResults,
    timeout,
    includeImages,
    includeAnswer,
  );

  /// Create a copy of SearchCommonOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchCommonOptionsImplCopyWith<_$SearchCommonOptionsImpl> get copyWith =>
      __$$SearchCommonOptionsImplCopyWithImpl<_$SearchCommonOptionsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchCommonOptionsImplToJson(this);
  }
}

abstract class _SearchCommonOptions implements SearchCommonOptions {
  const factory _SearchCommonOptions({
    final String language,
    final int maxResults,
    final Duration timeout,
    final bool? includeImages,
    final bool? includeAnswer,
  }) = _$SearchCommonOptionsImpl;

  factory _SearchCommonOptions.fromJson(Map<String, dynamic> json) =
      _$SearchCommonOptionsImpl.fromJson;

  @override
  String get language;
  @override
  int get maxResults;
  @override
  Duration get timeout;
  @override
  bool? get includeImages;
  @override
  bool? get includeAnswer;

  /// Create a copy of SearchCommonOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchCommonOptionsImplCopyWith<_$SearchCommonOptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
