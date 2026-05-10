import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/assistant_model.dart';

class AssistantListState {
  final List<AssistantModel> assistants;
  final bool isLoading;
  final String? error;
  final String searchQuery;

  const AssistantListState({
    this.assistants = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
  });

  AssistantListState copyWith({
    List<AssistantModel>? assistants,
    bool? isLoading,
    String? error,
    String? searchQuery,
    bool clearError = false,
  }) {
    return AssistantListState(
      assistants: assistants ?? this.assistants,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

final assistantListProvider =
    StateNotifierProvider<AssistantListNotifier, AssistantListState>((ref) {
  return AssistantListNotifier();
});

class AssistantListNotifier extends StateNotifier<AssistantListState> {
  final List<AssistantModel> _storage = [];

  AssistantListNotifier() : super(const AssistantListState());

  Future<void> loadAssistants() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      state = state.copyWith(assistants: List.from(_storage), isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<AssistantModel> createAssistant(AssistantModel assistant) async {
    _storage.add(assistant);
    state = state.copyWith(assistants: List.from(_storage));
    return assistant;
  }

  Future<AssistantModel> updateAssistant(AssistantModel assistant) async {
    final index = _storage.indexWhere((a) => a.id == assistant.id);
    if (index != -1) {
      _storage[index] = assistant.copyWith(updatedAt: DateTime.now());
      state = state.copyWith(assistants: List.from(_storage));
    }
    return _storage[index];
  }

  Future<void> deleteAssistant(String id) async {
    _storage.removeWhere((a) => a.id == id);
    state = state.copyWith(assistants: List.from(_storage));
  }

  AssistantModel? getAssistantById(String id) {
    try {
      return _storage.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  List<AssistantModel> get filteredAssistants {
    var list = state.assistants;
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      list = list
          .where((a) =>
              a.name.toLowerCase().contains(query) ||
              (a.description?.toLowerCase().contains(query) ?? false))
          .toList();
    }
    list.sort((a, b) =>
        (b.updatedAt ?? DateTime.now()).compareTo(a.updatedAt ?? DateTime.now()));
    return list;
  }
}
