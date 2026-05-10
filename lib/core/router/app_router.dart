import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../widgets/adaptive_scaffold.dart';
import '../widgets/slide_transition_page.dart';
import '../widgets/error_page.dart';
import '../../features/bookshelf/pages/bookshelf_page.dart';
import '../../features/library/pages/library_page.dart';
import '../../features/search/pages/search_page.dart';
import '../../features/settings/pages/settings_page.dart';
import '../../features/settings/pages/reader_settings_page.dart';
import '../../features/settings/pages/theme_settings_page.dart';
import '../../features/settings/pages/sync_settings_page.dart';
import '../../features/reader/pages/reader_page.dart';
import '../../features/bookmark/pages/bookmark_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/bookshelf',
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => ErrorPage(error: state.error.toString()),
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AdaptiveScaffold(child: child),
        routes: [
          GoRoute(path: '/bookshelf', builder: (context, state) => const BookshelfPage()),
          GoRoute(path: '/library', builder: (context, state) => const LibraryPage()),
          GoRoute(path: '/search', builder: (context, state) => const SearchPage()),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsPage(),
            routes: [
              GoRoute(
                path: 'reader',
                parentNavigatorKey: _rootNavigatorKey,
                pageBuilder: (context, state) => SlideTransitionPage(
                  child: const ReaderSettingsPage(),
                ),
              ),
              GoRoute(
                path: 'theme',
                parentNavigatorKey: _rootNavigatorKey,
                pageBuilder: (context, state) => SlideTransitionPage(
                  child: const ThemeSettingsPage(),
                ),
              ),
              GoRoute(
                path: 'sync',
                parentNavigatorKey: _rootNavigatorKey,
                pageBuilder: (context, state) => SlideTransitionPage(
                  child: const SyncSettingsPage(),
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/bookmarks',
            builder: (context, state) => const BookmarkPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/reader/:id',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => SlideTransitionPage(
          child: ReaderPage(bookId: int.parse(state.pathParameters['id']!)),
        ),
      ),
    ],
  );
});
