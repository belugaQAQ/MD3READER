import 'dart:async';

import 'package:uuid/uuid.dart';

import '../../../../core/utils/logger.dart' as app_logger;
import '../models/ai_models.dart';
import '../models/message_chunk.dart';
import '../models/provider_setting.dart';
import '../models/text_generation_params.dart';
import 'ai_provider.dart';
import 'providers/claude_provider.dart';
import 'providers/google_provider.dart';
import 'providers/openai_provider.dart';

class ProviderManager {
  static final ProviderManager _instance = ProviderManager._internal();
  static ProviderManager get instance => _instance;

  ProviderManager._internal();

  final Map<String, AiProvider> _providers = {};
  final Map<String, List<ModelInfo>> _modelCache = {};

  void registerProvider(AiProvider provider) {
    _providers[provider.providerType] = provider;
    app_logger.Logger.info('Registered AI provider: ${provider.displayName} (${provider.providerType})');
  }

  void registerAllDefaults() {
    if (!_providers.containsKey('openai')) {
      registerProvider(OpenAiProvider());
    }
    if (!_providers.containsKey('claude')) {
      registerProvider(ClaudeProvider());
    }
    if (!_providers.containsKey('google')) {
      registerProvider(GoogleProvider());
    }
  }

  AiProvider? getProvider(String type) {
    return _providers[type];
  }

  AiProvider? getProviderForSetting(ProviderSetting setting) {
    return _providers[setting.type];
  }

  List<AiProvider> getAllProviders() {
    return _providers.values.toList();
  }

  List<String> getRegisteredTypes() {
    return _providers.keys.toList();
  }

  bool hasProvider(String type) {
    return _providers.containsKey(type);
  }

  Stream<MessageChunk> streamText(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) {
    final provider = getProviderForSetting(setting);
    if (provider == null) {
      return Stream.fromIterable([
        MessageChunk(
          error: 'No provider registered for type: ${setting.type}',
          isFinished: true,
        ),
      ]);
    }
    return provider.streamText(setting, messages, params: params);
  }

  Future<UIMessage> generateText(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
  }) async {
    final provider = getProviderForSetting(setting);
    if (provider == null) {
      throw Exception('No provider registered for type: ${setting.type}');
    }
    return provider.generateText(setting, messages, params: params);
  }

  Future<List<ModelInfo>> listModels(ProviderSetting setting) async {
    final cacheKey = '${setting.id}_${setting.type}';
    if (_modelCache.containsKey(cacheKey)) {
      return _modelCache[cacheKey]!;
    }

    final provider = getProviderForSetting(setting);
    if (provider == null) {
      throw Exception('No provider registered for type: ${setting.type}');
    }

    try {
      final models = await provider.listModels(setting);
      _modelCache[cacheKey] = models;
      return models;
    } catch (e) {
      app_logger.Logger.error('Failed to list models for ${setting.type}', error: e);
      rethrow;
    }
  }

  Future<bool> testConnection(ProviderSetting setting) async {
    final provider = getProviderForSetting(setting);
    if (provider == null) {
      return false;
    }
    return provider.testConnection(setting);
  }

  Future<Map<String, bool>> testAllConnections(List<ProviderSetting> settings) async {
    final results = <String, bool>{};
    for (final setting in settings) {
      results[setting.id] = await testConnection(setting);
    }
    return results;
  }

  Stream<MessageChunk> streamWithAutoRetry(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
    int maxRetries = 2,
    Duration retryDelay = const Duration(seconds: 2),
  }) async* {
    int attempt = 0;
    ProviderSetting currentSetting = setting;

    while (attempt <= maxRetries) {
      bool shouldRetry = false;
      String? lastError;

      await for (final chunk in streamText(currentSetting, messages, params: params)) {
        if (chunk.error != null && !chunk.isFinished) {
          lastError = chunk.error;
          continue;
        }
        yield chunk;
        if (chunk.error != null && chunk.isFinished && attempt < maxRetries) {
          shouldRetry = true;
        }
      }

      if (!shouldRetry || lastError == null) break;

      attempt++;
      app_logger.Logger.warning(
        'Stream attempt $attempt failed for ${setting.name}: $lastError, retrying...',
      );

      if (setting.apiKeys.length > 1) {
        currentSetting = currentSetting.rotateKey();
      }

      await Future.delayed(retryDelay * attempt);
    }
  }

  Future<UIMessage> generateWithAutoRetry(
    ProviderSetting setting,
    List<UIMessage> messages, {
    TextGenerationParams? params,
    int maxRetries = 2,
    Duration retryDelay = const Duration(seconds: 2),
  }) async {
    int attempt = 0;
    ProviderSetting currentSetting = setting;

    while (attempt <= maxRetries) {
      try {
        return await generateText(currentSetting, messages, params: params);
      } catch (e) {
        attempt++;
        if (attempt > maxRetries) rethrow;

        app_logger.Logger.warning(
          'Generate attempt $attempt failed for ${setting.name}: $e, retrying...',
        );

        if (setting.apiKeys.length > 1) {
          currentSetting = currentSetting.rotateKey();
        }

        await Future.delayed(retryDelay * attempt);
      }
    }

    throw Exception('Max retries exceeded for ${setting.name}');
  }

  void clearModelCache({String? providerId}) {
    if (providerId != null) {
      _modelCache.removeWhere((key, _) => key.startsWith(providerId));
    } else {
      _modelCache.clear();
    }
  }

  void dispose() {
    _providers.clear();
    _modelCache.clear();
  }
}
