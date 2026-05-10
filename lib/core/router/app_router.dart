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
import '../../features/reader/pages/reader_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/bookshelf',
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    errorBuilder: (context, state) => ErrorPage(error: state.error.toString()),
    routes: [
      ShellRoute(
        builder: (context, state, child) => AdaptiveScaffold(child: child),
        routes: [
          GoRoute(path: '/bookshelf', builder: (context, state) => const BookshelfPage()),
          GoRoute(path: '/library', builder: (context, state) => const LibraryPage()),
          GoRoute(path: '/search', builder: (context, state) => const SearchPage()),
          GoRoute(path: '/settings', builder: (context, state) => const SettingsPage()),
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
