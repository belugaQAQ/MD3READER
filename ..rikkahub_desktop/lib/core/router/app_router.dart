import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';
import '../widgets/error_page.dart';
import '../widgets/slide_transition_page.dart';
import '../../features/chat/pages/home_page.dart';
import '../../features/chat/pages/chat_page.dart';
import '../../features/assistant/pages/assistants_page.dart';
import '../../features/assistant/pages/assistant_detail_page.dart';
import '../../features/assistant/pages/assistant_basic_page.dart';
import '../../features/assistant/pages/assistant_prompt_page.dart';
import '../../features/settings/pages/settings_page.dart';
import '../../features/settings/pages/general_settings_page.dart';
import '../../features/settings/pages/models_settings_page.dart';
import '../../features/settings/pages/providers_settings_page.dart';
import '../../features/settings/pages/provider_detail_page.dart';
import '../../features/settings/pages/assistants_settings_page.dart';
import '../../features/settings/pages/search_settings_page.dart';
import '../../features/settings/pages/tts_settings_page.dart';
import '../../features/settings/pages/mcp_settings_page.dart';
import '../../features/settings/pages/web_server_settings_page.dart';
import '../../features/settings/pages/backup_settings_page.dart';
import '../../features/settings/pages/about_settings_page.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => ErrorPage(error: state.error),
    routes: [
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => FadeTransitionPage(
          key: state.pageKey,
          child: const HomePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.chat,
        pageBuilder: (context, state) => FadeTransitionPage(
          key: state.pageKey,
          child: const HomePage(),
        ),
        routes: [
          GoRoute(
            path: 'new',
            name: 'chat-new',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const ChatPage(conversationId: 'new'),
            ),
          ),
          GoRoute(
            path: ':id',
            name: 'chat-detail',
            pageBuilder: (context, state) {
              final conversationId = state.pathParameters['id']!;
              return SlideTransitionPage(
                key: state.pageKey,
                child: ChatPage(conversationId: conversationId),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.assistant,
        pageBuilder: (context, state) => SlideTransitionPage(
          key: state.pageKey,
          child: const AssistantsPage(),
        ),
        routes: [
          GoRoute(
            path: ':id',
            name: 'assistant-detail',
            pageBuilder: (context, state) {
              final assistantId = state.pathParameters['id']!;
              return SlideTransitionPage(
                key: state.pageKey,
                child: AssistantDetailPage(assistantId: assistantId),
              );
            },
            routes: [
              GoRoute(
                path: 'basic',
                name: 'assistant-basic',
                pageBuilder: (context, state) {
                  final assistantId = state.pathParameters['id']!;
                  return SlideTransitionPage(
                    key: state.pageKey,
                    child: AssistantBasicPage(assistantId: assistantId),
                  );
                },
              ),
              GoRoute(
                path: 'prompt',
                name: 'assistant-prompt',
                pageBuilder: (context, state) {
                  final assistantId = state.pathParameters['id']!;
                  return SlideTransitionPage(
                    key: state.pageKey,
                    child: AssistantPromptPage(assistantId: assistantId),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        pageBuilder: (context, state) => SlideTransitionPage(
          key: state.pageKey,
          child: const SettingsPage(),
        ),
        routes: [
          GoRoute(
            path: 'general',
            name: 'settings-general',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const GeneralSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'models',
            name: 'settings-models',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const ModelsSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'providers',
            name: 'settings-providers',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const ProvidersSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'providers/:id',
            name: 'settings-provider-detail',
            pageBuilder: (context, state) {
              final providerId = state.pathParameters['id']!;
              return SlideTransitionPage(
                key: state.pageKey,
                child: ProviderDetailPage(providerId: providerId),
              );
            },
          ),
          GoRoute(
            path: 'assistants',
            name: 'settings-assistants',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const AssistantsSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'search',
            name: 'settings-search',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const SearchSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'tts',
            name: 'settings-tts',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const TtsSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'mcp',
            name: 'settings-mcp',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const McpSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'web-server',
            name: 'settings-web-server',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const WebServerSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'backup',
            name: 'settings-backup',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const BackupSettingsPage(),
            ),
          ),
          GoRoute(
            path: 'about',
            name: 'settings-about',
            pageBuilder: (context, state) => SlideTransitionPage(
              key: state.pageKey,
              child: const AboutSettingsPage(),
            ),
          ),
        ],
      ),
    ],
  );
});
