import 'dart:convert';
import 'package:dio/dio.dart';
import '../../models/search_result.dart';
import '../../models/search_service_options.dart';
import '../search_service.dart';

class ZhipuSearch extends SearchService<SearchServiceOptions> {
  @override
  String get name => 'Zhipu AI';

  @override
  String get identifier => 'zhipu';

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
          'model': options.model ?? 'glm-4-flash',
          'messages': [
            {
              'role': 'user',
              'content': query,
            }
          ],
          'tools': [
            {
              'type': 'web_search',
              'web_search': {
                'enable': true,
                'search_query': query,
              }
            }
          ],
          'max_tokens': 2048,
        },
      );

      final data = response.data;
      final choices = data['choices'] as List<dynamic>? ?? [];
      if (choices.isEmpty) {
        return SearchResult(results: [], query: query);
      }

      final message = choices.first['message'];
      final content = message?['content'] ?? '';
      final toolCalls = message?['tool_calls'] as List<dynamic>? ?? [];

      final results = <SearchResultItem>[];
      for (final toolCall in toolCalls) {
        if (toolCall['type'] == 'web_search') {
          final searchResult = toolCall['web_search'];
          if (searchResult != null && searchResult['search_result'] != null) {
            for (final item in searchResult['search_result']) {
              results.add(SearchResultItem(
                title: item['title'] ?? '',
                url: item['link'] ?? item['url'] ?? '',
                snippet: item['content'],
                content: item['content'],
                publishedDate: item['publish_time'] != null
                    ? DateTime.tryParse(item['publish_time'])
                    : null,
              ));
            }
          }
        }
      }

      if (results.isEmpty && content.isNotEmpty) {
        results.add(SearchResultItem(
          title: 'AI Summary',
          url: '',
          snippet: content,
          content: content,
          metadata: {'type': 'ai_summary'},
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
    throw UnimplementedError('Zhipu does not support direct URL scraping');
  }

  @override
  Future<bool> testConnection(SearchServiceOptions options) async {
    try {
      final dio = _buildDio(options, const Duration(seconds: 15));
      await dio.post('/chat/completions', data: {
        'model': options.model ?? 'glm-4-flash',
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
      baseUrl: options.apiUrl ?? 'https://open.bigmodel.cn/api/paas/v4',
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
