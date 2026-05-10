import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import '../datasources/local/database/app_database.dart';
import '../repositories/conversation_repository.dart';
import '../repositories/message_node_repository.dart';
import '../repositories/memory_repository.dart';
import '../repositories/favorite_repository.dart';
import '../repositories/provider_setting_repository.dart';

final routerProvider = Provider<GoRouter>((ref) => ref.watch(appRouterProvider));

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final conversationRepositoryProvider = Provider<ConversationRepository>((ref) {
  return ConversationRepositoryImpl(ref.watch(appDatabaseProvider));
});

final messageNodeRepositoryProvider = Provider<MessageNodeRepository>((ref) {
  return MessageNodeRepository(ref.watch(appDatabaseProvider));
});

final memoryRepositoryProvider = Provider<MemoryRepository>((ref) {
  return MemoryRepository(ref.watch(appDatabaseProvider));
});

final favoriteRepositoryProvider = Provider<FavoriteRepository>((ref) {
  return FavoriteRepository(ref.watch(appDatabaseProvider));
});

final providerSettingRepositoryProvider = Provider<ProviderSettingRepository>((ref) {
  return ProviderSettingRepository(ref.watch(appDatabaseProvider));
});

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

final localeProvider = StateProvider<Locale?>((ref) => const Locale('zh'));

final supportedLocalesProvider = Provider<List<Locale>>((ref) => const [
      Locale('zh'),
      Locale('en'),
      Locale('ja'),
      Locale('ko'),
    ]);

final currentLocaleProvider = StateProvider<Locale>((ref) => const Locale('zh'));

final isLoadingProvider = StateProvider<bool>((ref) => false);

final errorProvider = StateProvider<String?>((ref) => null);
