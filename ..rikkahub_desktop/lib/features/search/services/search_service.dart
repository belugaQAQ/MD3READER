import '../models/search_result.dart';
import '../models/search_service_options.dart';

abstract class SearchService<T extends SearchServiceOptions> {
  String get name;

  String get identifier;

  bool get requiresApiKey;

  Future<SearchResult> search(
    String query,
    T options,
    SearchCommonOptions commonOptions,
  );

  Future<ScrapedResult> scrape(
    String url,
    T options,
    SearchCommonOptions commonOptions,
  );

  Future<bool> testConnection(T options);
}
