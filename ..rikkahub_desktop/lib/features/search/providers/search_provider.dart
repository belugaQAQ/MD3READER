import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/search_result.dart';
import '../models/search_service_options.dart';
import '../services/search_service.dart';
import '../services/engines/search_engine_factory.dart';

class SearchState {
  final String selectedEngine;
  final Map<String, SearchServiceOptions> engineConfigs;
  final SearchResult? lastResult;
  final bool isSearching;
  final bool isTesting;
  final String? error;
  final String searchQuery;

  const SearchState({
    this.selectedEngine = 'tavily',
    this.engineConfigs = const {},
    this.lastResult,
    this.isSearching = false,
    this.isTesting = false,
    this.error,
    this.searchQuery = '',
  });

  SearchState copyWith({
    String? selectedEngine,
    Map<String, SearchServiceOptions>? engineConfigs,
    SearchResult? lastResult,
    bool? isSearching,
    bool? isTesting,
    String? error,
    String? searchQuery,
    SearchResult? removeLastResult,
  }) {
    return SearchState(
      selectedEngine: selectedEngine ?? this.selectedEngine,
      engineConfigs: engineConfigs ?? this.engineConfigs,
      lastResult: removeLastResult == null ? (lastResult ?? this.lastResult) : null,
      isSearching: isSearching ?? this.isSearching,
      isTesting: isTesting ?? this.isTesting,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final searchProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) => SearchNotifier());

class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(const SearchState());

  SearchService<SearchServiceOptions> get _currentEngine =>
      SearchEngineFactory.create(state.selectedEngine);

  SearchServiceOptions _getConfigFor(String engineId) {
    return state.engineConfigs[engineId] ?? const SearchServiceOptions();
  }

  void selectEngine(String identifier) {
    if (SearchEngineFactory.isRegistered(identifier)) {
      state = state.copyWith(selectedEngine: identifier, error: null);
    }
  }

  void updateConfig(String engineId, SearchServiceOptions config) {
    final newConfigs = Map<String, SearchServiceOptions>.from(state.engineConfigs);
    newConfigs[engineId] = config;
    state = state.copyWith(engineConfigs: newConfigs);
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> performSearch({String? query}) async {
    final searchQuery = query?.trim() ?? state.searchQuery.trim();
    if (searchQuery.isEmpty) {
      state = state.copyWith(error: 'Please enter a search query');
      return;
    }

    state = state.copyWith(isSearching: true, error: null);

    try {
      final engine = _currentEngine;
      final config = _getConfigFor(state.selectedEngine);

      final result = await engine.search(
        searchQuery,
        config,
        const SearchCommonOptions(),
      );

      state = state.copyWith(
        isSearching: false,
        lastResult: result,
        searchQuery: searchQuery,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<void> testConnection() async {
    state = state.copyWith(isTesting: true, error: null);

    try {
      final engine = _currentEngine;
      final config = _getConfigFor(state.selectedEngine);

      final success = await engine.testConnection(config);

      if (success) {
        state = state.copyWith(
          isTesting: false,
          error: null,
        );
      } else {
        state = state.copyWith(
          isTesting: false,
          error: 'Connection test failed',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isTesting: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<ScrapedResult?> scrapeUrl(String url) async {
    try {
      final engine = _currentEngine;
      final config = _getConfigFor(state.selectedEngine);

      return await engine.scrape(url, config, const SearchCommonOptions());
    } catch (e) {
      rethrow;
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void clearResults() {
    state = state.copyWith(removeLastResult: const SearchResult(results: []));
  }
}
