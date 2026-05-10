import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class PerplexitySearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Perplexity';

  @override
  String get identifier => 'perplexity';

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
        '/chat/completions',
        data: {
          'model': options.model ?? 'sonar-pro',
          'messages': [
            {
              'role': 'system',
              'content': 'You are a helpful assistant that provides accurate, well-sourced answers.',
            },
            {
              'role': 'user',
              'content': query,
            }
          ],
          'max_tokens': 2048,
          'temperature': 0.2,
          'search_recency_filter': options.extraParams?['recency'] ?? 'month',
          'return_citations': true,
          'return_images': commonOptions.includeImages ?? false,
        },
      );

      final data = response.data;
      final choices = data['choices'] as List<dynamic>? ?? [];
      if (choices.isEmpty) {
        return SearchResult(results: [], query: query);
      }

      final message = choices.first['message'];
      final content = message?['content'] ?? '';
      final citations = data['citations'] as List<dynamic>? ?? [];

      final results = <SearchResultItem>[];

      for (final citation in citations) {
        results.add(SearchResultItem(
          title: citation['title'] ?? '',
          url: citation['url'] ?? '',
          snippet: citation['snippet'],
          content: citation['content'],
          metadata: {'citation_index': citation['index']},
        ));
      }

      if (content.isNotEmpty) {
        results.insert(0, SearchResultItem(
          title: 'AI Answer',
          url: '',
          snippet: content,
          content: content,
          metadata: {'type': 'ai_answer'},
        ));
      }

      return SearchResult(
        results: results.take(options.maxResults ?? commonOptions.maxResults).toList(),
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
    throw UnimplementedError('Perplexity does not support direct URL scraping');
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final dio = _buildDio(options, const Duration(seconds: 15));
      await dio.post('/chat/completions', data: {
        'model': options.model ?? 'sonar-pro',
        'messages': [{'role': 'user', 'content': 'hi'}],
        'max_tokens': 5,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Dio _buildDio(SearchServiceOptions options, Duration timeout) {
    return Dio(BaseOptions(
      baseUrl: options.apiUrl ?? 'https://api.perplexity.ai',
      connectTimeout: timeout,
      receiveTimeout: timeout,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${options.apiKey}',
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
        final errorData = e.response?.data;
        String errorMsg = 'Request failed';
        if (errorData is Map<String, dynamic>) {
          errorMsg = errorData['error']?['message'] ?? errorMsg;
        }
        if (statusCode == 401 || statusCode == 403) {
          return Exception('Invalid API key: $errorMsg');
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
