import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class TavilySearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Tavily';

  @override
  String get identifier => 'tavily';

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
          'api_key': options.apiKey,
          'query': query,
          'max_results': options.maxResults ?? commonOptions.maxResults,
          'search_depth': (options.depth ?? 1) > 1 ? 'advanced' : 'basic',
          'include_answer': commonOptions.includeAnswer ?? false,
          'include_images': commonOptions.includeImages ?? false,
        },
      );

      final data = response.data;
      final results = <SearchResultItem>[];

      if (data['results'] != null) {
        for (final item in data['results']) {
          results.add(SearchResultItem(
            title: item['title'] ?? '',
            url: item['url'] ?? '',
            snippet: item['content'],
            content: item['content'],
            score: (item['score'] as num?)?.toDouble(),
            publishedDate: item['published_date'] != null
                ? DateTime.tryParse(item['published_date'])
                : null,
          ));
        }
      }

      return SearchResult(
        results: results,
        query: query,
        totalCount: results.length,
        elapsedTime: Duration(milliseconds: response.headers.value('X-Response-Time') != null
            ? int.tryParse(response.headers.value('X-Response-Time')!) ?? 0
            : 0),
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
        '/extract',
        data: {
          'api_key': options.apiKey,
          'urls': [url],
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
        content: firstResult['raw_content'] ?? '',
        markdownContent: firstResult['markdown_content'],
        images: firstResult['images']?.cast<String>(),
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
        'api_key': options.apiKey,
        'query': 'test',
        'max_results': 1,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'https://api.tavily.com',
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
