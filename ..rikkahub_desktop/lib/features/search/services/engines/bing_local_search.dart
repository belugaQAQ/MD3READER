import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class BingLocalSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Bing Local';

  @override
  String get identifier => 'bing_local';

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
      final response = await dio.get(
        '/v7.0/search',
        queryParameters: {
          'q': query,
          'count': options.maxResults ?? commonOptions.maxResults,
          'setLang': commonOptions.language,
          'mkt': options.extraParams?['market'] ?? 'en-US',
          'safeSearch': options.extraParams?['safeSearch'] ?? 'Moderate',
          'answerCount': commonOptions.includeAnswer == true
              ? ['WebPages', 'News']
              : ['WebPages'],
        },
      );

      final data = response.data;
      final webPages = data['webPages']?['value'] as List<dynamic>? ?? [];
      final results = <SearchResultItem>[];

      for (final item in webPages) {
        results.add(SearchResultItem(
          title: item['name'] ?? '',
          url: item['url'] ?? '',
          snippet: item['snippet'],
          content: item['snippet'],
          publishedDate: item['dateLastCrawled'] != null
              ? DateTime.tryParse(item['dateLastCrawled'])
              : null,
          score: null,
          metadata: {
            'displayUrl': item['displayUrl'],
            'deepLinks': item['deepLinks'],
          },
        ));
      }

      return SearchResult(
        results: results,
        query: query,
        totalCount: data['webPages']?['totalEstimatedMatches'] ?? results.length,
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
        '/v7.0/web/details',
        queryParameters: {'url': url},
      );

      final data = response.data;
      return ScrapedResult(
        url: data['url'] ?? url,
        title: data['name'] ?? '',
        content: data['description'] ?? '',
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final dio = _buildDio(options, const Duration(seconds: 10));
      await dio.get('/v7.0/search', queryParameters: {
        'q': 'test',
        'count': 1,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'https://api.bing.microsoft.com',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: {
        'Content-Type': 'application/json',
        'Ocp-Apim-Subscription-Key': options.apiKey ?? '',
      },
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
          return Exception('Invalid API key (Ocp-Apim-Subscription-Key)');
        } else if (statusCode == 429) {
          return Exception('Rate limit exceeded');
        } else if (statusCode != null && statusCode >= 500) {
          return Exception('Bing API server error ($statusCode)');
        }
        return Exception('Request failed: ${e.message}');
      default:
        return Exception('Network error: ${e.message}');
    }
  }
}
