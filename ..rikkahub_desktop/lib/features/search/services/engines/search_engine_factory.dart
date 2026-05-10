import '../search_service.dart';
import '../../models/search_service_options.dart';
import 'tavily_search.dart';
import 'exa_search.dart';
import 'zhipu_search.dart';
import 'brave_search.dart';
import 'searxng_search.dart';
import 'bing_local_search.dart';
import 'perplexity_search.dart';
import 'google_search.dart';

class SearchEngineFactory {
  static final Map<String, SearchService<SearchServiceOptions> Function()> _registry = {
    'tavily': () => TavilySearch(),
    'exa': () => ExaSearch(),
    'zhipu': () => ZhipuSearch(),
    'brave': () => BraveSearch(),
    'searxng': () => SearXNGSearch(),
    'bing_local': () => BingLocalSearch(),
    'perplexity': () => PerplexitySearch(),
    'google': () => GoogleSearch(),
  };

  static SearchService<SearchServiceOptions> create(String identifier) {
    final factory = _registry[identifier];
    if (factory == null) {
      throw ArgumentError('Unknown search engine: $identifier');
    }
    return factory();
  }

  static List<SearchService<SearchServiceOptions>> getAllEngines() {
    return _registry.values.map((factory) => factory()).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  static List<String> getAvailableIdentifiers() {
    return _registry.keys.toList()..sort();
  }

  static bool isRegistered(String identifier) {
    return _registry.containsKey(identifier);
  }

  static void register(
    String identifier,
    SearchService<SearchServiceOptions> Function() factory,
  ) {
    _registry[identifier] = factory;
  }
}
