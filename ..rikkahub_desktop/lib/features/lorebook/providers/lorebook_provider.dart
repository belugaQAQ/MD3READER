import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/lorebook_model.dart';

class LorebookListState {
  final List<Lorebook> lorebooks;
  final bool isLoading;
  final String? error;
  final String searchQuery;

  const LorebookListState({
    this.lorebooks = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
  });

  LorebookListState copyWith({
    List<Lorebook>? lorebooks,
    bool? isLoading,
    String? error,
    String? searchQuery,
    bool clearError = false,
  }) {
    return LorebookListState(
      lorebooks: lorebooks ?? this.lorebooks,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final lorebookListProvider =
    StateNotifierProvider<LorebookListNotifier, LorebookListState>((ref) {
  return LorebookListNotifier();
});

class LorebookListNotifier extends StateNotifier<LorebookListState> {
  final List<Lorebook> _storage = [];

  LorebookListNotifier() : super(const LorebookListState());

  Future<void> loadLorebooks() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      state = state.copyWith(lorebooks: List.from(_storage), isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<Lorebook> createLorebook(Lorebook lorebook) async {
    _storage.add(lorebook);
    state = state.copyWith(lorebooks: List.from(_storage));
    return lorebook;
  }

  Future<Lorebook> updateLorebook(Lorebook lorebook) async {
    final index = _storage.indexWhere((l) => l.id == lorebook.id);
    if (index != -1) {
      _storage[index] = lorebook.copyWith(updatedAt: DateTime.now());
      state = state.copyWith(lorebooks: List.from(_storage));
    }
    return _storage[index];
  }

  Future<void> deleteLorebook(String id) async {
    _storage.removeWhere((l) => l.id == id);
    state = state.copyWith(lorebooks: List.from(_storage));
  }

  Lorebook? getLorebookById(String id) {
    try {
      return _storage.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  List<Lorebook> get filteredLorebooks {
    var list = state.lorebooks;
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list
          .where((l) =>
              l.name.toLowerCase().contains(query) ||
              (l.description?.toLowerCase().contains(query) ?? false))
          .toList();
    }
    list.sort((a, b) =>
        (b.updatedAt ?? DateTime.now()).compareTo(a.updatedAt ?? DateTime.now()));
    return list;
  }

  List<String> get allLorebookIds => _storage.map((l) => l.id).toList();

  Map<String, String> get lorebookNameMap => {
        for (final l in _storage) l.id: l.name
      };
}
