import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class BraveSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Brave Search';

  @override
  String get identifier => 'brave';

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
      final queryParams = <String, dynamic>{
        'q': query,
        'count': options.maxResults ?? commonOptions.maxResults,
        'search_lang': commonOptions.language,
        'freshness': options.extraParams?['freshness'],
        ...?options.extraParams,
      };
      queryParams.removeWhere((key, value) => value == null);

      final response = await dio.get(
        '/res/v1/web/search',
        queryParameters: queryParams,
      );

      final data = response.data;
      final webResults = data['web']?['results'] as List<dynamic>? ?? [];
      final results = <SearchResultItem>[];

      for (final item in webResults) {
        results.add(SearchResultItem(
          title: item['title'] ?? '',
          url: item['url'] ?? '',
          snippet: item['description'],
          faviconUrl: _extractFavicon(item['url']),
          publishedDate: item['age'] != null ? _parseAge(item['age']) : null,
          score: (item['score'] as num?)?.toDouble(),
        ));
      }

      return SearchResult(
        results: results,
        query: query,
        totalCount: data['web']?['total'] ?? results.length,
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
        '/res/v1/web/info',
        queryParameters: {'url': url},
      );

      final data = response.data;
      return ScrapedResult(
        url: data['url'] ?? url,
        title: data['title'] ?? '',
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
      await dio.get('/res/v1/web/search', queryParameters: {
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
      baseUrl: options.apiUrl ?? 'https://api.search.brave.com',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Accept-Encoding': 'gzip',
        'X-Subscription-Token': options.apiKey ?? '',
      },
    ));
  }

  String? _extractFavicon(String? url) {
    if (url == null || url.isEmpty) return null;
    try {
      final uri = Uri.parse(url);
      return '${uri.scheme}://${uri.host}/favicon.ico';
    } catch (_) {
      return null;
    }
  }

  DateTime? _parseAge(String age) {
    try {
      final now = DateTime.now();
      if (age.endsWith('d')) {
        final days = int.parse(age.replaceAll(RegExp(r'[^0-9]'), ''));
        return now.subtract(Duration(days: days));
      } else if (age.endsWith('w')) {
        final weeks = int.parse(age.replaceAll(RegExp(r'[^0-9]'), ''));
        return now.subtract(Duration(days: weeks * 7));
      } else if (age.endsWith('m')) {
        final months = int.parse(age.replaceAll(RegExp(r'[^0-9]'), ''));
        return now.subtract(Duration(days: months * 30));
      } else if (age.endsWith('y')) {
        final years = int.parse(age.replaceAll(RegExp(r'[^0-9]'), ''));
        return now.subtract(Duration(days: years * 365));
      }
    } catch (_) {}
    return null;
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
          return Exception('Invalid API key or subscription token');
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
