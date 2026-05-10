import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_result.freezed.dart';
part 'search_result.g.dart';

@freezed
class SearchResult with _$SearchResult {
  const factory SearchResult({
    required List<SearchResultItem> results,
    String? query,
    int? totalCount,
    Duration? elapsedTime,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}

@freezed
class SearchResultItem with _$SearchResultItem {
  const factory SearchResultItem({
    required String title,
    required String url,
    String? snippet,
    String? content,
    String? faviconUrl,
    DateTime? publishedDate,
    double? score,
    Map<String, dynamic>? metadata,
  }) = _SearchResultItem;

  factory SearchResultItem.fromJson(Map<String, dynamic> json) =>
      _$SearchResultItemFromJson(json);
}

@freezed
class ScrapedResult with _$ScrapedResult {
  const factory ScrapedResult({
    required String url,
    required String title,
    required String content,
    String? markdownContent,
    List<String>? links,
    List<String>? images,
  }) = _ScrapedResult;

  factory ScrapedResult.fromJson(Map<String, dynamic> json) =>
      _$ScrapedResultFromJson(json);
}

@freezed
class SearchCommonOptions with _$SearchCommonOptions {
  const factory SearchCommonOptions({
    @Default('en') String language,
    @Default(10) int maxResults,
    @Default(Duration(seconds: 30)) Duration timeout,
    bool? includeImages,
    bool? includeAnswer,
  }) = _SearchCommonOptions;

  factory SearchCommonOptions.fromJson(Map<String, dynamic> json) =>
      _$SearchCommonOptionsFromJson(json);
}
