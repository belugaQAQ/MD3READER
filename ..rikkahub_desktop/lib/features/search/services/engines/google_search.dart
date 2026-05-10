import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class GoogleSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Google Custom Search';

  @override
  String get identifier => 'google';

  @override
  bool get requiresApiKey => true;

  @override
  Future<SearchResult> search(
    String query,
    SearchServiceOptions options,
    SearchCommonOptions commonOptions,
  ) async {
    final cx = options.extraParams?['cx'] ?? options.extraParams?['searchEngineId'];
    if (cx == null) {
      throw Exception('Custom Search Engine ID (cx) is required');
    }

    final dio = _buildDio(options, commonOptions.timeout);

    try {
      final response = await dio.get(
        '',
        queryParameters: {
          'key': options.apiKey,
          'cx': cx,
          'q': query,
          'num': options.maxResults ?? commonOptions.maxResults,
          'hl': commonOptions.language,
          'gl': options.extraParams?['gl'],
          'lr': options.extraParams?['lr'],
          'safe': options.extraParams?['safe'] ?? 'off',
          'filter': options.extraParams?['filter'] ?? '0',
        },
      );

      final data = response.data;
      final items = data['items'] as List<dynamic>? ?? [];
      final results = <SearchResultItem>[];

      for (final item in items) {
        results.add(SearchResultItem(
          title: item['title'] ?? '',
          url: item['link'] ?? '',
          snippet: item['snippet'],
          content: item['snippet'],
          faviconUrl: _extractFavicon(item['link']),
          publishedDate: item['pagemap']?['metatags']?[0]?['article:published_time'] != null
              ? DateTime.tryParse(item['pagemap']['metatags'][0]['article:published_time'])
              : null,
          metadata: {
            'displayLink': item['displayLink'],
            'formattedUrl': item['formattedUrl'],
            'htmlTitle': item['htmlTitle'],
            'htmlSnippet': item['htmlSnippet'],
          },
        ));
      }

      final searchInfo = data['searchInformation'];

      return SearchResult(
        results: results,
        query: query,
        totalCount: searchInfo?['totalResults'] != null
            ? int.tryParse(searchInfo['totalResults'].toString().replaceAll(',', ''))
            : results.length,
        elapsedTime: searchInfo?['searchTime'] != null
            ? Duration(milliseconds: ((searchInfo['searchTime'] as num) * 1000).toInt())
            : null,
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
    throw UnimplementedError('Google Custom Search does not support direct URL scraping');
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final cx = options.extraParams?['cx'] ?? options.extraParams?['searchEngineId'];
      if (cx == null) return false;

      final dio = _buildDio(options, const Duration(seconds: 10));
      await dio.get('', queryParameters: {
        'key': options.apiKey,
        'cx': cx,
        'q': 'test',
        'num': 1,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'https://www.googleapis.com/customsearch/v1',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: {'Content-Type': 'application/json'},
    ));
  }

  String? _extractFavicon(String? url) {
    if (url == null || url.isEmpty) return null;
    try {
      final uri = Uri.parse(url);
      return 'https://www.google.com/s2/favicons?domain=${uri.host}&sz=32';
    } catch (_) {
      return null;
    }
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final errorData = e.response?.data;
        String errorMsg = 'Request failed';
        if (errorData is Map<String, dynamic>) {
          errorMsg = errorData['error']?['message'] ?? errorMsg;
        }
        if (statusCode == 400) {
          return Exception('Bad request: $errorMsg');
        } else if (statusCode == 403) {
          return Exception('API key invalid or quota exceeded: $errorMsg');
        } else if (statusCode == 429) {
          return Exception('Rate limit exceeded');
        } else if (statusCode != null && statusCode >= 500) {
          return Exception('Server error ($statusCode): $errorMsg');
        }
        return Exception(errorMsg);
      default:
        return Exception('Network error: ${e.message}');
    }
  }
}
