import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class ExaSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Exa';

  @override
  String get identifier => 'exa';

  @override
  bool get requiresApiKey => true;

  @override
  Future<SearchResult> search(
    String query,
    SearchServiceOptions options,
    SearchCommonOptions commonOptions,
  ) async {
    final dio = _buildDio(options, commonOptions.timeout);

    try {
      final response = await dio.post(
        '/search',
        data: {
          'query': query,
          'num_results': options.maxResults ?? commonOptions.maxResults,
          'type': options.model ?? 'auto',
          'contents': commonOptions.includeAnswer == true
              ? {'text': {'max_characters': 1000}}
              : null,
          ...?options.extraParams,
        },
        options: Options(
          headers: {'x-api-key': options.apiKey ?? ''},
        ),
      );

      final data = response.data;
      final results = <SearchResultItem>[];

      if (data['results'] != null) {
        for (final item in data['results']) {
          results.add(SearchResultItem(
            title: item['title'] ?? '',
            url: item['url'] ?? '',
            snippet: item['text'],
            content: item['text'],
            publishedDate: item['publishedDate'] != null
                ? DateTime.tryParse(item['publishedDate'])
                : null,
            score: (item['score'] as num?)?.toDouble(),
            faviconUrl: item['faviconUrl'],
          ));
        }
      }

      return SearchResult(
        results: results,
        query: query,
        totalCount: results.length,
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
      final response = await dio.post(
        '/get_contents',
        data: {
          'urls': [url],
          'text': {'maxCharacters': 10000},
        },
        options: Options(
          headers: {'x-api-key': options.apiKey ?? ''},
        ),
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
        content: firstResult['text'] ?? '',
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final dio = _buildDio(options, const Duration(seconds: 10));
      await dio.post('/search', data: {
        'query': 'test',
        'num_results': 1,
      }, options: Options(
        headers: {'x-api-key': options.apiKey ?? ''},
      ));
      return true;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'https://api.exa.ai',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: {'Content-Type': 'application/json'},
    ));
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return Exception('Invalid API key');
        } else if (statusCode == 429) {
          return Exception('Rate limit exceeded');
        } else if (statusCode != null && statusCode >= 500) {
          return Exception('Server error ($statusCode)');
        }
        return Exception('Request failed: ${e.message}');
      default:
        return Exception('Network error: ${e.message}');
    }
  }
}
