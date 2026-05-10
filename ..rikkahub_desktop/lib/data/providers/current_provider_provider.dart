import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/provider_setting.dart';
import 'providers.dart';
import '../../services/ai/provider/ai_provider.dart';
import '../../services/ai/provider/providers/openai_provider.dart';

final currentProviderSettingProvider = StateNotifierProvider<CurrentProviderNotifier, ProviderSetting?>((ref) {
  return CurrentProviderNotifier(ref);
});

class CurrentProviderNotifier extends StateNotifier<ProviderSetting?> {
  final Ref _ref;

  CurrentProviderNotifier(this._ref) : super(null) {
    _loadDefaultProvider();
  }

  Future<void> _loadDefaultProvider() async {
    final repo = _ref.read(providerSettingRepositoryProvider);
    final providers = await repo.getAllProviderSettings();
    final enabledProviders = providers.where((p) => p.isEnabled).toList();
    if (enabledProviders.isNotEmpty) {
      state = enabledProviders.first;
    }
  }

  Future<void> setProvider(ProviderSetting setting) async {
    state = setting;
  }

  AiProvider? getProvider() {
    if (state == null) return null;
    
    switch (state!.type) {
      case ProviderType.openai:
        return OpenAIProvider();
      case ProviderType.anthropic:
        return OpenAIProvider();
      case ProviderType.google:
        return OpenAIProvider();
      case ProviderType.custom:
        return OpenAIProvider();
    }
  }
}

final enabledProvidersProvider = FutureProvider<List<ProviderSetting>>((ref) async {
  final repo = ref.watch(providerSettingRepositoryProvider);
  final providers = await repo.getAllProviderSettings();
  return providers.where((p) => p.isEnabled).toList();
});
