// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchResultImpl _$$SearchResultImplFromJson(Map<String, dynamic> json) =>
    _$SearchResultImpl(
      results: (json['results'] as List<dynamic>)
          .map((e) => SearchResultItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      query: json['query'] as String?,
      totalCount: (json['totalCount'] as num?)?.toInt(),
      elapsedTime: json['elapsedTime'] == null
          ? null
          : Duration(microseconds: (json['elapsedTime'] as num).toInt()),
    );

Map<String, dynamic> _$$SearchResultImplToJson(_$SearchResultImpl instance) =>
    <String, dynamic>{
      'results': instance.results,
      'query': instance.query,
      'totalCount': instance.totalCount,
      'elapsedTime': instance.elapsedTime?.inMicroseconds,
    };

_$SearchResultItemImpl _$$SearchResultItemImplFromJson(
  Map<String, dynamic> json,
) => _$SearchResultItemImpl(
  title: json['title'] as String,
  url: json['url'] as String,
  snippet: json['snippet'] as String?,
  content: json['content'] as String?,
  faviconUrl: json['faviconUrl'] as String?,
  publishedDate: json['publishedDate'] == null
      ? null
      : DateTime.parse(json['publishedDate'] as String),
  score: (json['score'] as num?)?.toDouble(),
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$SearchResultItemImplToJson(
  _$SearchResultItemImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'url': instance.url,
  'snippet': instance.snippet,
  'content': instance.content,
  'faviconUrl': instance.faviconUrl,
  'publishedDate': instance.publishedDate?.toIso8601String(),
  'score': instance.score,
  'metadata': instance.metadata,
};

_$ScrapedResultImpl _$$ScrapedResultImplFromJson(
  Map<String, dynamic> json,
) => _$ScrapedResultImpl(
  url: json['url'] as String,
  title: json['title'] as String,
  content: json['content'] as String,
  markdownContent: json['markdownContent'] as String?,
  links: (json['links'] as List<dynamic>?)?.map((e) => e as String).toList(),
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$ScrapedResultImplToJson(_$ScrapedResultImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'title': instance.title,
      'content': instance.content,
      'markdownContent': instance.markdownContent,
      'links': instance.links,
      'images': instance.images,
    };

_$SearchCommonOptionsImpl _$$SearchCommonOptionsImplFromJson(
  Map<String, dynamic> json,
) => _$SearchCommonOptionsImpl(
  language: json['language'] as String? ?? 'en',
  maxResults: (json['maxResults'] as num?)?.toInt() ?? 10,
  timeout: json['timeout'] == null
      ? const Duration(seconds: 30)
      : Duration(microseconds: (json['timeout'] as num).toInt()),
  includeImages: json['includeImages'] as bool?,
  includeAnswer: json['includeAnswer'] as bool?,
);

Map<String, dynamic> _$$SearchCommonOptionsImplToJson(
  _$SearchCommonOptionsImpl instance,
) => <String, dynamic>{
  'language': instance.language,
  'maxResults': instance.maxResults,
  'timeout': instance.timeout.inMicroseconds,
  'includeImages': instance.includeImages,
  'includeAnswer': instance.includeAnswer,
};
