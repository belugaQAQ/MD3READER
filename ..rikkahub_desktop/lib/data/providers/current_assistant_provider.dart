import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/assistant.dart';
import '../repositories/assistant_repository.dart';

const _uuid = Uuid();

class CurrentAssistantState {
  final Assistant? currentAssistant;
  final List<Assistant> allAssistants;
  final bool isLoading;
  final String? error;

  const CurrentAssistantState({
    this.currentAssistant,
    this.allAssistants = const [],
    this.isLoading = false,
    this.error,
  });

  CurrentAssistantState copyWith({
    Assistant? currentAssistant,
    List<Assistant>? allAssistants,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return CurrentAssistantState(
      currentAssistant: currentAssistant ?? this.currentAssistant,
      allAssistants: allAssistants ?? this.allAssistants,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final currentAssistantProvider =
    StateNotifierProvider<CurrentAssistantNotifier, CurrentAssistantState>((ref) {
  return CurrentAssistantNotifier(ref.watch(assistantRepositoryProvider));
});

class CurrentAssistantNotifier extends StateNotifier<CurrentAssistantState> {
  final AssistantRepository _repository;
  bool _isInitialized = false;

  CurrentAssistantNotifier(this._repository) : super(const CurrentAssistantState());

  Future<void> initialize() async {
    if (_isInitialized) return;
    
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final assistants = await _repository.getAllAssistants();
      
      if (assistants.isEmpty) {
        final defaultAssistant = await _createDefaultAssistant();
        state = state.copyWith(
          currentAssistant: defaultAssistant,
          allAssistants: [defaultAssistant],
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          currentAssistant: assistants.first,
          allAssistants: assistants,
          isLoading: false,
        );
      }
      
      _isInitialized = true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '初始化助手失败: $e',
      );
    }
  }

  Future<Assistant> _createDefaultAssistant() async {
    final defaultAssistant = Assistant(
      id: _uuid.v4(),
      name: '默认助手',
      systemPrompt: '',
      temperature: 0.7,
      modelId: 'gpt-4',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    return await _repository.insertAssistant(defaultAssistant);
  }

  Future<void> switchAssistant(Assistant assistant) async {
    if (state.currentAssistant?.id == assistant.id) return;
    
    state = state.copyWith(currentAssistant: assistant);
  }

  Future<void> refreshAssistants() async {
    try {
      final assistants = await _repository.getAllAssistants();
      final currentId = state.currentAssistant?.id;
      
      Assistant? newCurrent;
      if (currentId != null) {
        newCurrent = assistants.where((a) => a.id == currentId).firstOrNull;
      }
      newCurrent ??= assistants.firstOrNull;
      
      state = state.copyWith(
        currentAssistant: newCurrent,
        allAssistants: assistants,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(error: '刷新助手列表失败: $e');
    }
  }

  Future<void> addAssistant(Assistant assistant) async {
    try {
      final created = await _repository.insertAssistant(assistant);
      final updatedList = [...state.allAssistants, created];
      state = state.copyWith(
        allAssistants: updatedList,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(error: '添加助手失败: $e');
    }
  }

  Future<void> removeAssistant(String id) async {
    try {
      await _repository.deleteAssistant(id);
      final updatedList = state.allAssistants.where((a) => a.id != id).toList();
      
      Assistant? newCurrent = state.currentAssistant;
      if (newCurrent?.id == id) {
        newCurrent = updatedList.firstOrNull;
      }
      
      state = state.copyWith(
        currentAssistant: newCurrent,
        allAssistants: updatedList,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(error: '删除助手失败: $e');
    }
  }
}
