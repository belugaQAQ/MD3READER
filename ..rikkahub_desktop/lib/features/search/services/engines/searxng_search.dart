import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class SearXNGSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'SearXNG';

  @override
  String get identifier => 'searxng';

  @override
  bool get requiresApiKey => false;

  @override
  Future<SearchResult> search(
    String query,
    SearchServiceOptions options,
    SearchCommonOptions commonOptions,
  ) async {
    final dio = _buildDio(options, commonOptions.timeout);

    try {
      final queryParams = <String, dynamic>{
        'q': query,
        'format': 'json',
        'language': commonOptions.language,
        'general': options.maxResults ?? commonOptions.maxResults,
        'categories': options.extraParams?['categories'] ?? 'general',
        'engines': options.extraParams?['engines'],
        'time_range': options.extraParams?['time_range'],
      };
      queryParams.removeWhere((key, value) => value == null);

      final response = await dio.get(
        '/search',
        queryParameters: queryParams,
      );

      final data = response.data;
      final rawResults = data['results'] as List<dynamic>? ?? [];
      final results = <SearchResultItem>[];

      for (final item in rawResults) {
        results.add(SearchResultItem(
          title: item['title'] ?? '',
          url: item['url'] ?? '',
          snippet: item['content'],
          content: item['content'],
          faviconUrl: item['favicon'],
          publishedDate: item['publishedDate'] != null
              ? DateTime.tryParse(item['publishedDate'])
              : null,
          score: (item['score'] as num?)?.toDouble(),
          metadata: {
            'engine': item['engine'],
            'parsed_url': item['parsed_url'],
          },
        ));
      }

      int? totalCount;
      if (data['number_of_results'] != null) {
        totalCount = data['number_of_results'] as int;
      }

      return SearchResult(
        results: results,
        query: query,
        totalCount: totalCount,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<ScrapedResult> scrape(
    String url,
    SearchServiceOptions options,
    SearchCommonOptions commonOptions,
  ) async {
    final dio = _buildDio(options, commonOptions.timeout);

    try {
      final response = await dio.get(
        '',
        queryParameters: {
          'url': url,
          'format': 'json',
        },
      );

      final data = response.data;
      final results = data['results'] as List<dynamic>? ?? [];
      if (results.isEmpty) {
        throw Exception('No content extracted from URL');
      }

      final firstResult = results.first;
      return ScrapedResult(
        url: firstResult['url'] ?? url,
        title: firstResult['title'] ?? '',
        content: firstResult['content'] ?? '',
        links: (firstResult['links'] as List<dynamic>?)?.cast<String>(),
        images: (firstResult['images'] as List<dynamic>?)?.cast<String>(),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final dio = _buildDio(options, const Duration(seconds: 10));
      final response = await dio.get('', queryParameters: {
        'format': 'json',
      });
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (options.apiKey != null && options.apiKey!.isNotEmpty) {
      headers['Authorization'] = 'Bearer ${options.apiKey}';
    }

    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'http://localhost:8888',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: headers,
    ));
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timeout - please check your SearXNG instance URL');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return Exception('Authentication failed');
        } else if (statusCode == 429) {
          return Exception('Rate limit exceeded');
        } else if (statusCode != null && statusCode >= 500) {
          return Exception('SearXNG server error ($statusCode)');
        }
        return Exception('SearXNG request failed: ${e.message}');
      case DioExceptionType.connectionError:
        return Exception('Cannot connect to SearXNG instance at configured URL');
      default:
        return Exception('Network error: ${e.message}');
    }
  }
}
