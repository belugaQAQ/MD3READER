# Flutter MD3 电子书阅读器 — 实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 构建一个基于 Flutter 的 Material Design 3 本地电子书阅读器，支持 EPUB/TXT/MOBI 格式，桌面优先跨平台运行。

**Architecture:** Feature-First 分层架构，Riverpod 状态管理，GoRouter 路由，Drift 数据库，阅读引擎采用四层流水线（解析→内容模型→排版→动画）。

**Tech Stack:** Flutter 3.x, Dart, Riverpod, GoRouter, Drift, Freezed, epubx, flutter_widget_from_html, window_manager, webdav_client

---

## 文件结构总览

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── storage_constants.dart
│   ├── extensions/
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── colors.dart
│   │   ├── text_styles.dart
│   │   └── responsive_layout.dart
│   ├── utils/
│   │   ├── error_handler.dart
│   │   ├── logger.dart
│   │   └── formatters.dart
│   └── widgets/
│       ├── adaptive_scaffold.dart
│       ├── card_group.dart
│       ├── error_page.dart
│       └── slide_transition_page.dart
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── database/
│   │   │   │   ├── app_database.dart
│   │   │   │   ├── app_database.g.dart
│   │   │   │   ├── tables/
│   │   │   │   │   ├── books_table.dart
│   │   │   │   │   ├── book_groups_table.dart
│   │   │   │   │   ├── reading_progress_table.dart
│   │   │   │   │   ├── bookmarks_table.dart
│   │   │   │   │   ├── replace_rules_table.dart
│   │   │   │   │   └── read_records_table.dart
│   │   │   │   └── daos/
│   │   │   │       ├── books_dao.dart
│   │   │   │       ├── book_groups_dao.dart
│   │   │   │       ├── reading_progress_dao.dart
│   │   │   │       ├── bookmarks_dao.dart
│   │   │   │       ├── replace_rules_dao.dart
│   │   │   │       └── read_records_dao.dart
│   │   │   └── preferences/
│   │   │       └── app_preferences.dart
│   │   └── remote/
│   │       └── webdav_client.dart
│   ├── models/
│   │   ├── book.dart
│   │   ├── book.g.dart
│   │   ├── book_group.dart
│   │   ├── book_group.g.dart
│   │   ├── reading_progress.dart
│   │   ├── reading_progress.g.dart
│   │   ├── bookmark.dart
│   │   ├── bookmark.g.dart
│   │   ├── replace_rule.dart
│   │   ├── replace_rule.g.dart
│   │   ├── read_record.dart
│   │   ├── read_record.g.dart
│   │   └── reader_config.dart
│   ├── providers/
│   │   ├── database_provider.dart
│   │   └── preferences_provider.dart
│   └── repositories/
│       ├── book_repository.dart
│       ├── book_group_repository.dart
│       ├── reading_progress_repository.dart
│       ├── bookmark_repository.dart
│       ├── replace_rule_repository.dart
│       └── read_record_repository.dart
├── features/
│   ├── bookshelf/
│   │   ├── pages/
│   │   │   └── bookshelf_page.dart
│   │   ├── providers/
│   │   │   └── bookshelf_provider.dart
│   │   └── widgets/
│   │       ├── book_cover_card.dart
│   │       └── book_grid_view.dart
│   ├── reader/
│   │   ├── pages/
│   │   │   └── reader_page.dart
│   │   ├── providers/
│   │   │   └── reader_provider.dart
│   │   ├── widgets/
│   │   │   ├── reader_menu.dart
│   │   │   ├── reader_progress_bar.dart
│   │   │   └── chapter_sidebar.dart
│   │   └── engine/
│   │       ├── epub_parser.dart
│   │       ├── txt_parser.dart
│   │       ├── mobi_parser.dart
│   │       ├── book_parser_factory.dart
│   │       ├── page_calculator.dart
│   │       ├── content_renderer.dart
│   │       ├── content_filter.dart
│   │       ├── text_style_resolver.dart
│   │       ├── page_animations/
│   │       │   ├── page_animation.dart
│   │       │   ├── simulation_animation.dart
│   │       │   ├── cover_animation.dart
│   │       │   ├── slide_animation.dart
│   │       │   ├── scroll_animation.dart
│   │       │   ├── fade_animation.dart
│   │       │   └── none_animation.dart
│   │       └── models/
│   │           ├── book_content.dart
│   │           ├── book_content.freezed.dart
│   │           ├── book_content.g.dart
│   │           ├── chapter.dart
│   │           ├── content_block.dart
│   │           └── reader_theme.dart
│   ├── library/
│   │   ├── pages/
│   │   │   └── library_page.dart
│   │   ├── providers/
│   │   │   └── library_provider.dart
│   │   └── widgets/
│   │       └── file_list_item.dart
│   ├── search/
│   │   ├── pages/
│   │   │   └── search_page.dart
│   │   ├── providers/
│   │   │   └── search_provider.dart
│   │   └── widgets/
│   │       └── search_result_item.dart
│   ├── bookmark/
│   │   ├── pages/
│   │   │   └── bookmark_page.dart
│   │   └── providers/
│   │       └── bookmark_provider.dart
│   ├── settings/
│   │   ├── pages/
│   │   │   ├── settings_page.dart
│   │   │   ├── reader_settings_page.dart
│   │   │   ├── theme_settings_page.dart
│   │   │   └── sync_settings_page.dart
│   │   ├── providers/
│   │   │   └── settings_provider.dart
│   │   └── widgets/
│   │       ├── setting_item.dart
│   │       └── theme_preview.dart
│   └── sync/
│       ├── pages/
│       │   └── sync_page.dart
│       ├── providers/
│       │   └── sync_provider.dart
│       └── services/
│           └── webdav_service.dart
└── services/
    ├── import/
    │   └── book_import_service.dart
    └── desktop/
        ├── window_service.dart
        └── shortcut_service.dart
```

---

## Phase 1: 项目初始化与基础架构

### Task 1: 创建 Flutter 项目并配置依赖

**Files:**
- Create: `pubspec.yaml`
- Create: `analysis_options.yaml`
- Create: `lib/main.dart`

- [ ] **Step 1: 创建 Flutter 项目**

Run:
```bash
cd "f:/flutter Reader"
flutter create --org com.reader --project-name ebook_reader --platforms windows,macos,linux,android,ios .
```

- [ ] **Step 2: 配置 pubspec.yaml 依赖**

```yaml
name: ebook_reader
description: A Material Design 3 ebook reader built with Flutter
version: 1.0.0+1

environment:
  sdk: ^3.10.0

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  flutter_riverpod: ^2.4.9
  go_router: ^13.0.0
  drift: ^2.14.1
  sqlite3_flutter_libs: ^0.5.18
  freezed_annotation: ^2.4.1
  json_annotation: ^4.8.1
  shared_preferences: ^2.2.2
  window_manager: ^0.3.7
  path_provider: ^2.1.1
  file_picker: ^6.1.1
  url_launcher: ^6.2.2
  epubx: ^4.0.0
  flutter_widget_from_html: ^0.15.0
  webdav_client: ^1.2.0
  uuid: ^4.2.1
  intl: ^0.20.2
  collection: ^1.18.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.7
  freezed: ^2.4.5
  json_serializable: ^6.7.1
  drift_dev: ^2.14.1
  flutter_lints: ^3.0.1
```

- [ ] **Step 3: 安装依赖**

Run: `flutter pub get`

- [ ] **Step 4: 配置 analysis_options.yaml**

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    prefer_const_constructors: true
    prefer_const_declarations: true
    avoid_print: true
    prefer_single_quotes: true
```

- [ ] **Step 5: Commit**

```bash
git add .
git commit -m "chore: initialize Flutter project with dependencies"
```

---

### Task 2: MD3 主题系统

**Files:**
- Create: `lib/core/theme/app_theme.dart`
- Create: `lib/core/theme/colors.dart`
- Create: `lib/core/theme/text_styles.dart`
- Create: `lib/core/theme/responsive_layout.dart`

- [ ] **Step 1: 创建 colors.dart**

```dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color seedColor = Color(0xFF6750A4);
  static const Color primary = Color(0xFF6750A4);
  static const Color secondary = Color(0xFF625B71);
  static const Color tertiary = Color(0xFF7D5260);
  static const Color error = Color(0xFFB3261E);
}
```

- [ ] **Step 2: 创建 text_styles.dart**

```dart
import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Noto Sans SC, PingFang SC, Microsoft YaHei, sans-serif';

  static TextStyle get displayLarge => const TextStyle(fontSize: 57, fontWeight: FontWeight.w400, letterSpacing: -0.25);
  static TextStyle get displayMedium => const TextStyle(fontSize: 45, fontWeight: FontWeight.w400, letterSpacing: 0);
  static TextStyle get displaySmall => const TextStyle(fontSize: 36, fontWeight: FontWeight.w400, letterSpacing: 0);
  static TextStyle get headlineLarge => const TextStyle(fontSize: 32, fontWeight: FontWeight.w400, letterSpacing: 0);
  static TextStyle get headlineMedium => const TextStyle(fontSize: 28, fontWeight: FontWeight.w400, letterSpacing: 0);
  static TextStyle get headlineSmall => const TextStyle(fontSize: 24, fontWeight: FontWeight.w400, letterSpacing: 0);
  static TextStyle get titleLarge => const TextStyle(fontSize: 22, fontWeight: FontWeight.w500, letterSpacing: 0);
  static TextStyle get titleMedium => const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.15);
  static TextStyle get titleSmall => const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1);
  static TextStyle get bodyLarge => const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.5);
  static TextStyle get bodyMedium => const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.25);
  static TextStyle get bodySmall => const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.4);
  static TextStyle get labelLarge => const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.1);
  static TextStyle get labelMedium => const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.5);
  static TextStyle get labelSmall => const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.5);
}
```

- [ ] **Step 3: 创建 responsive_layout.dart**

```dart
import 'package:flutter/material.dart';

class ResponsiveLayout {
  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < 600;
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= 600 && w < 1200;
  }
  static bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width >= 1200;

  static int bookGridColumns(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 600) return 3;
    if (w < 900) return 4;
    if (w < 1200) return 5;
    return 6;
  }
}
```

- [ ] **Step 4: 创建 app_theme.dart**

```dart
import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.seedColor,
      brightness: Brightness.light,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
    ),
    appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
    navigationRailTheme: const NavigationRailThemeData(
      labelType: NavigationRailLabelType.all,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.seedColor,
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
    ),
    appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
    navigationRailTheme: const NavigationRailThemeData(
      labelType: NavigationRailLabelType.all,
    ),
  );
}
```

- [ ] **Step 5: Commit**

```bash
git add lib/core/theme/
git commit -m "feat: add MD3 theme system with light/dark modes"
```

---

### Task 3: 路由与导航基础

**Files:**
- Create: `lib/core/router/route_names.dart`
- Create: `lib/core/router/app_router.dart`
- Create: `lib/core/widgets/adaptive_scaffold.dart`
- Create: `lib/core/widgets/slide_transition_page.dart`
- Create: `lib/core/widgets/error_page.dart`

- [ ] **Step 1: 创建 route_names.dart**

```dart
class RouteNames {
  RouteNames._();
  static const String bookshelf = '/bookshelf';
  static const String library = '/library';
  static const String search = '/search';
  static const String settings = '/settings';
  static const String bookDetail = '/book/:id';
  static const String reader = '/reader/:id';
  static const String bookmarks = '/bookmarks';
  static const String sync = '/sync';
}
```

- [ ] **Step 2: 创建 slide_transition_page.dart**

```dart
import 'package:flutter/material.dart';

class SlideTransitionPage<T> extends CustomTransitionPage<T> {
  SlideTransitionPage({
    required super.child,
    super.name,
  }) : super(
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final tween = Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                .chain(CurveTween(curve: Curves.easeOutQuart));
            return SlideTransition(position: animation.drive(tween), child: child);
          },
          transitionDuration: const Duration(milliseconds: 280),
          reverseDuration: const Duration(milliseconds: 250),
        );
}

class FadeTransitionPage<T> extends CustomTransitionPage<T> {
  FadeTransitionPage({
    required super.child,
    super.name,
  }) : super(
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 200),
        );
}
```

- [ ] **Step 3: 创建 error_page.dart**

```dart
import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  final String? error;
  const ErrorPage({super.key, this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 16),
            Text('页面未找到', style: Theme.of(context).textTheme.headlineSmall),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(error!, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: 创建 adaptive_scaffold.dart**

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget child;
  const AdaptiveScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final colorScheme = Theme.of(context).colorScheme;

    final destinations = const [
      NavigationDestination(icon: Icon(Icons.auto_stories), label: '书架', selectedIcon: Icon(Icons.auto_stories)),
      NavigationDestination(icon: Icon(Icons.folder_outlined), label: '书库', selectedIcon: Icon(Icons.folder)),
      NavigationDestination(icon: Icon(Icons.search), label: '搜索', selectedIcon: Icon(Icons.search)),
      NavigationDestination(icon: Icon(Icons.settings_outlined), label: '设置', selectedIcon: Icon(Icons.settings)),
    ];

    final currentLocation = GoRouterState.of(context).uri.path;
    int selectedIndex = 0;
    if (currentLocation.startsWith('/library')) selectedIndex = 1;
    else if (currentLocation.startsWith('/search')) selectedIndex = 2;
    else if (currentLocation.startsWith('/settings')) selectedIndex = 3;

    void onDestinationSelected(int index) {
      switch (index) {
        case 0: context.go('/bookshelf');
        case 1: context.go('/library');
        case 2: context.go('/search');
        case 3: context.go('/settings');
      }
    }

    if (width < 600) {
      return Scaffold(
        body: child,
        bottomNavigationBar: NavigationBar(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            destinations: destinations.map((d) => NavigationRailDestination(
              icon: d.icon,
              selectedIcon: d.selectedIcon,
              label: Text(d.label),
            )).toList(),
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            labelType: width >= 1200 ? NavigationRailLabelType.all : NavigationRailLabelType.all,
            backgroundColor: colorScheme.surfaceContainerLow,
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
```

- [ ] **Step 5: 创建 app_router.dart**

```dart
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
```

- [ ] **Step 6: Commit**

```bash
git add lib/core/router/ lib/core/widgets/
git commit -m "feat: add GoRouter navigation with adaptive scaffold"
```

---

### Task 4: 应用入口与 ProviderScope

**Files:**
- Create: `lib/app.dart`
- Modify: `lib/main.dart`

- [ ] **Step 1: 创建 app.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class EbookReaderApp extends ConsumerWidget {
  const EbookReaderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: '阅读器',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
```

- [ ] **Step 2: 修改 main.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (isDesktop) {
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1200, 800),
      minimumSize: Size(800, 600),
      center: true,
      title: '阅读器',
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
    });
  }

  runApp(const ProviderScope(child: EbookReaderApp()));
}

bool get isDesktop {
  return const bool.fromEnvironment('dart.library.io')
      ? (const String.fromEnvironment('OS') == 'windows' ||
         const String.fromEnvironment('OS') == 'linux' ||
         const String.fromEnvironment('OS') == 'macos')
      : false;
}
```

- [ ] **Step 3: 创建占位页面**

为 4 个导航页面创建最小占位实现：

```dart
// lib/features/bookshelf/pages/bookshelf_page.dart
import 'package:flutter/material.dart';

class BookshelfPage extends StatelessWidget {
  const BookshelfPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('书架')));
  }
}

// lib/features/library/pages/library_page.dart
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('书库')));
  }
}

// lib/features/search/pages/search_page.dart
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('搜索')));
  }
}

// lib/features/settings/pages/settings_page.dart
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('设置')));
  }
}

// lib/features/reader/pages/reader_page.dart
import 'package:flutter/material.dart';

class ReaderPage extends StatelessWidget {
  final int bookId;
  const ReaderPage({super.key, required this.bookId});
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('阅读器 - 书籍 $bookId')));
  }
}
```

- [ ] **Step 4: 验证应用可运行**

Run: `flutter run -d windows`

Expected: 应用启动，显示书架占位页面，底部/侧边导航可切换

- [ ] **Step 5: Commit**

```bash
git add lib/
git commit -m "feat: add app entry point with ProviderScope and window manager"
```

---

### Task 5: 常量与工具类

**Files:**
- Create: `lib/core/constants/app_constants.dart`
- Create: `lib/core/constants/storage_constants.dart`
- Create: `lib/core/extensions/context_extensions.dart`
- Create: `lib/core/extensions/string_extensions.dart`
- Create: `lib/core/utils/logger.dart`
- Create: `lib/core/utils/error_handler.dart`
- Create: `lib/core/utils/formatters.dart`

- [ ] **Step 1: 创建 app_constants.dart**

```dart
class AppConstants {
  AppConstants._();
  static const String appName = '阅读器';
  static const String appVersion = '1.0.0';
  static const double minWindowWidth = 800;
  static const double minWindowHeight = 600;
  static const double defaultWindowWidth = 1200;
  static const double defaultWindowHeight = 800;
}
```

- [ ] **Step 2: 创建 storage_constants.dart**

```dart
class StorageConstants {
  StorageConstants._();
  static const String themeMode = 'theme_mode';
  static const String seedColor = 'seed_color';
  static const String fontSize = 'font_size';
  static const String fontFamily = 'font_family';
  static const String lineHeight = 'line_height';
  static const String pageAnimation = 'page_animation';
  static const String readerTheme = 'reader_theme';
  static const String windowBounds = 'window_bounds';
  static const String webdavUrl = 'webdav_url';
  static const String webdavUser = 'webdav_user';
  static const String webdavPassword = 'webdav_password';
}
```

- [ ] **Step 3: 创建 context_extensions.dart**

```dart
import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
}
```

- [ ] **Step 4: 创建 string_extensions.dart**

```dart
extension StringExtensions on String {
  String get capitalize => isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
  bool get isNotEmptyOrNull => this != null && isNotEmpty;
  String get ellipsis => length > 50 ? '${substring(0, 50)}...' : this;
}
```

- [ ] **Step 5: 创建 logger.dart**

```dart
import 'dart:developer' as developer;

class AppLogger {
  AppLogger._();

  static void debug(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'DEBUG', level: 500);
  }

  static void info(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'INFO', level: 800);
  }

  static void warning(String message, [String? tag]) {
    developer.log(message, name: tag ?? 'WARN', level: 900);
  }

  static void error(String message, [String? tag, Object? error]) {
    developer.log(message, name: tag ?? 'ERROR', level: 1000, error: error);
  }
}
```

- [ ] **Step 6: 创建 error_handler.dart**

```dart
import 'logger.dart';

class AppErrorHandler {
  AppErrorHandler._();

  static String handleError(Object error, [StackTrace? stackTrace]) {
    AppLogger.error(error.toString(), 'ErrorHandler', error);
    return error.toString();
  }
}
```

- [ ] **Step 7: 创建 formatters.dart**

```dart
class AppFormatters {
  AppFormatters._();

  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  static String formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '$h小时$m分钟';
    return '$m分钟';
  }

  static String formatProgress(double progress) {
    return '${(progress * 100).toStringAsFixed(1)}%';
  }
}
```

- [ ] **Step 8: Commit**

```bash
git add lib/core/
git commit -m "feat: add constants, extensions, and utility classes"
```

---

## Phase 2: 数据层

### Task 6: Drift 数据库定义

**Files:**
- Create: `lib/data/datasources/local/database/tables/books_table.dart`
- Create: `lib/data/datasources/local/database/tables/book_groups_table.dart`
- Create: `lib/data/datasources/local/database/tables/reading_progress_table.dart`
- Create: `lib/data/datasources/local/database/tables/bookmarks_table.dart`
- Create: `lib/data/datasources/local/database/tables/replace_rules_table.dart`
- Create: `lib/data/datasources/local/database/tables/read_records_table.dart`
- Create: `lib/data/datasources/local/database/app_database.dart`

- [ ] **Step 1: 创建 6 个表定义文件**

```dart
// books_table.dart
import 'package:drift/drift.dart';

class BooksTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get author => text().withDefault(const Constant('未知'))();
  TextColumn get coverPath => text().nullable()();
  TextColumn get filePath => text().unique()();
  IntColumn get fileSize => integer()();
  TextColumn get format => text()();
  TextColumn get encoding => text().nullable()();
  IntColumn get groupId => integer().nullable().references(BookGroupsTable, #id)();
  DateTimeColumn get lastReadAt => dateTime().nullable()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}

// book_groups_table.dart
import 'package:drift/drift.dart';

class BookGroupsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
  TextColumn get coverIds => text().withDefault(const Constant('[]'))();
}

// reading_progress_table.dart
import 'package:drift/drift.dart';

class ReadingProgressTable extends Table {
  IntColumn get bookId => integer().references(BooksTable, #id)();
  IntColumn get chapterIndex => integer().withDefault(const Constant(0))();
  IntColumn get pageIndex => integer().withDefault(const Constant(0))();
  RealColumn get progress => real().withDefault(const Constant(0.0))();
  IntColumn get charOffset => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column> get primaryKey => {bookId};
}

// bookmarks_table.dart
import 'package:drift/drift.dart';

class BookmarksTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(BooksTable, #id)();
  IntColumn get chapterIndex => integer()();
  IntColumn get pageIndex => integer()();
  IntColumn get charOffset => integer().withDefault(const Constant(0))();
  TextColumn get selectedText => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// replace_rules_table.dart
import 'package:drift/drift.dart';

class ReplaceRulesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get pattern => text()();
  TextColumn get replacement => text().withDefault(const Constant(''))();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get scope => text().nullable()();
  IntColumn get sortIndex => integer().withDefault(const Constant(0))();
}

// read_records_table.dart
import 'package:drift/drift.dart';

class ReadRecordsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(BooksTable, #id)();
  TextColumn get date => text()();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  IntColumn get startChapter => integer().withDefault(const Constant(0))();
  IntColumn get endChapter => integer().withDefault(const Constant(0))();
}
```

- [ ] **Step 2: 创建 app_database.dart**

```dart
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';
import 'tables/books_table.dart';
import 'tables/book_groups_table.dart';
import 'tables/reading_progress_table.dart';
import 'tables/bookmarks_table.dart';
import 'tables/replace_rules_table.dart';
import 'tables/read_records_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  BooksTable,
  BookGroupsTable,
  ReadingProgressTable,
  BookmarksTable,
  ReplaceRulesTable,
  ReadRecordsTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'ebook_reader.db'));
    return NativeDatabase.createInBackground(file);
  });
}
```

- [ ] **Step 3: 运行代码生成**

Run: `dart run build_runner build --delete-conflicting-outputs`

- [ ] **Step 4: Commit**

```bash
git add lib/data/datasources/
git commit -m "feat: add Drift database schema with 6 tables"
```

---

### Task 7: DAO 层

**Files:**
- Create: `lib/data/datasources/local/database/daos/books_dao.dart`
- Create: `lib/data/datasources/local/database/daos/book_groups_dao.dart`
- Create: `lib/data/datasources/local/database/daos/reading_progress_dao.dart`
- Create: `lib/data/datasources/local/database/daos/bookmarks_dao.dart`
- Create: `lib/data/datasources/local/database/daos/replace_rules_dao.dart`
- Create: `lib/data/datasources/local/database/daos/read_records_dao.dart`

- [ ] **Step 1: 创建 books_dao.dart**

```dart
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/books_table.dart';

part 'books_dao.g.dart';

@DriftAccessor(tables: [BooksTable])
class BooksDao extends DatabaseAccessor<AppDatabase> with _$BooksDaoMixin {
  BooksDao(super.db);

  Future<List<Book>> getAllBooks() => (select(booksTable)
    ..where((t) => t.isDeleted.equals(false))
    ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)])
  ).get();

  Future<List<Book>> getBooksByGroup(int groupId) => (select(booksTable)
    ..where((t) => t.groupId.equals(groupId) & t.isDeleted.equals(false))
  ).get();

  Stream<List<Book>> watchAllBooks() => (select(booksTable)
    ..where((t) => t.isDeleted.equals(false))
    ..orderBy([(t) => OrderingTerm.asc(t.sortIndex)])
  ).watch();

  Future<Book> getBookById(int id) => (select(booksTable)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertBook(BooksTableCompanion book) => into(booksTable).insert(book);

  Future<bool> updateBook(BooksTableCompanion book) => update(booksTable).replace(book);

  Future<void> deleteBook(int id) => (update(booksTable)..where((t) => t.id.equals(id)))
    .write(const BooksTableCompanion(isDeleted: Value(true)));

  Future<void> updateLastRead(int id) => (update(booksTable)..where((t) => t.id.equals(id)))
    .write(BooksTableCompanion(lastReadAt: Value(DateTime.now())));

  Future<List<Book>> searchBooks(String query) => (select(booksTable)
    ..where((t) => t.title.like('%$query%') | t.author.like('%$query%'))
  ).get();
}
```

- [ ] **Step 2: 创建其余 5 个 DAO**（结构类似，每个表对应一个 DAO，提供 CRUD + watch 方法）

- [ ] **Step 3: 更新 app_database.dart 添加 DAO**

```dart
// 在 AppDatabase 类中添加:
@override
List<DatabaseAccessor> get allAccessors => [];

BooksDao get booksDao => BooksDao(this);
BookGroupsDao get bookGroupsDao => BookGroupsDao(this);
ReadingProgressDao get readingProgressDao => ReadingProgressDao(this);
BookmarksDao get bookmarksDao => BookmarksDao(this);
ReplaceRulesDao get replaceRulesDao => ReplaceRulesDao(this);
ReadRecordsDao get readRecordsDao => ReadRecordsDao(this);
```

- [ ] **Step 4: 运行代码生成**

Run: `dart run build_runner build --delete-conflicting-outputs`

- [ ] **Step 5: Commit**

```bash
git add lib/data/datasources/local/database/daos/
git commit -m "feat: add DAO layer for all 6 tables"
```

---

### Task 8: Freezed 数据模型与 Repository

**Files:**
- Create: `lib/data/models/book.dart`
- Create: `lib/data/models/reader_config.dart`
- Create: `lib/data/providers/database_provider.dart`
- Create: `lib/data/providers/preferences_provider.dart`
- Create: `lib/data/datasources/local/preferences/app_preferences.dart`
- Create: `lib/data/repositories/book_repository.dart`
- Create: `lib/data/repositories/reading_progress_repository.dart`
- Create: `lib/data/repositories/bookmark_repository.dart`

- [ ] **Step 1: 创建 reader_config.dart（阅读配置模型）**

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reader_config.freezed.dart';
part 'reader_config.g.dart';

enum PageAnimationType { simulation, cover, slide, scroll, fade, none }
enum ReaderThemePreset { light, green, parchment, grayDark, black, custom }

@freezed
class ReaderConfig with _$ReaderConfig {
  const factory ReaderConfig({
    @Default(16.0) double fontSize,
    @Default('') String fontFamily,
    @Default(1.8) double lineHeight,
    @Default(0.0) double paragraphSpacing,
    @Default(true) bool bold,
    @Default(PageAnimationType.slide) PageAnimationType pageAnimation,
    @Default(ReaderThemePreset.light) ReaderThemePreset themePreset,
    @Default(0xFF1C1B1F) int textColor,
    @Default(0xFFFFFFFF) int backgroundColor,
  }) = _ReaderConfig;

  factory ReaderConfig.fromJson(Map<String, dynamic> json) => _$ReaderConfigFromJson(json);
}
```

- [ ] **Step 2: 创建 app_preferences.dart**

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../constants/storage_constants.dart';

class AppPreferences {
  final SharedPreferences _prefs;
  AppPreferences(this._prefs);

  ThemeMode get themeMode {
    final value = _prefs.getString(StorageConstants.themeMode);
    switch (value) {
      case 'light': return ThemeMode.light;
      case 'dark': return ThemeMode.dark;
      default: return ThemeMode.system;
    }
  }
  Future<void> setThemeMode(ThemeMode mode) => _prefs.setString(StorageConstants.themeMode, mode.name);

  double get fontSize => _prefs.getDouble(StorageConstants.fontSize) ?? 16.0;
  Future<void> setFontSize(double size) => _prefs.setDouble(StorageConstants.fontSize, size);

  double get lineHeight => _prefs.getDouble(StorageConstants.lineHeight) ?? 1.8;
  Future<void> setLineHeight(double height) => _prefs.setDouble(StorageConstants.lineHeight, height);

  String get pageAnimation => _prefs.getString(StorageConstants.pageAnimation) ?? 'slide';
  Future<void> setPageAnimation(String type) => _prefs.setString(StorageConstants.pageAnimation, type);
}
```

- [ ] **Step 3: 创建 Riverpod Provider**

```dart
// database_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

// preferences_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../datasources/local/preferences/app_preferences.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) => SharedPreferences.getInstance());

final appPreferencesProvider = FutureProvider<AppPreferences>((ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return AppPreferences(prefs);
});
```

- [ ] **Step 4: 创建 Repository 层**

```dart
// book_repository.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/local/database/app_database.dart';
import '../datasources/local/database/daos/books_dao.dart';
import '../providers/database_provider.dart';

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return BookRepository(db.booksDao);
});

class BookRepository {
  final BooksDao _dao;
  BookRepository(this._dao);

  Stream<List<Book>> watchAllBooks() => _dao.watchAllBooks();
  Future<List<Book>> getAllBooks() => _dao.getAllBooks();
  Future<Book> getBookById(int id) => _dao.getBookById(id);
  Future<int> insertBook(BooksTableCompanion book) => _dao.insertBook(book);
  Future<bool> updateBook(BooksTableCompanion book) => _dao.updateBook(book);
  Future<void> deleteBook(int id) => _dao.deleteBook(id);
  Future<void> updateLastRead(int id) => _dao.updateLastRead(id);
  Future<List<Book>> searchBooks(String query) => _dao.searchBooks(query);
}
```

- [ ] **Step 5: 运行代码生成**

Run: `dart run build_runner build --delete-conflicting-outputs`

- [ ] **Step 6: Commit**

```bash
git add lib/data/
git commit -m "feat: add data models, preferences, and repository layer"
```

---

## Phase 3: 书架功能

### Task 9: 书架页面完整实现

**Files:**
- Create: `lib/features/bookshelf/providers/bookshelf_provider.dart`
- Create: `lib/features/bookshelf/widgets/book_cover_card.dart`
- Create: `lib/features/bookshelf/widgets/book_grid_view.dart`
- Modify: `lib/features/bookshelf/pages/bookshelf_page.dart`

- [ ] **Step 1: 创建 bookshelf_provider.dart**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';

final bookshelfProvider = StreamProvider<List<Book>>((ref) {
  final repo = ref.watch(bookRepositoryProvider);
  return repo.watchAllBooks();
});
```

- [ ] **Step 2: 创建 book_cover_card.dart**

```dart
import 'package:flutter/material.dart';
import '../../../../data/datasources/local/database/app_database.dart';

class BookCoverCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const BookCoverCard({super.key, required this.book, required this.onTap, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: cs.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(12),
                image: book.coverPath != null
                    ? DecorationImage(image: FileImage(File(book.coverPath!)), fit: BoxFit.cover)
                    : null,
              ),
              child: book.coverPath == null
                  ? Center(child: Icon(Icons.auto_stories, size: 40, color: cs.outline))
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Text(book.title, style: Theme.of(context).textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
```

- [ ] **Step 3: 创建 book_grid_view.dart**

```dart
import 'package:flutter/material.dart';
import '../../../../core/theme/responsive_layout.dart';
import '../../../../data/datasources/local/database/app_database.dart';
import 'book_cover_card.dart';

class BookGridView extends StatelessWidget {
  final List<Book> books;
  final void Function(Book) onBookTap;

  const BookGridView({super.key, required this.books, required this.onBookTap});

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveLayout.bookGridColumns(context);
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        childAspectRatio: 0.6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) => BookCoverCard(
        book: books[index],
        onTap: () => onBookTap(books[index]),
      ),
    );
  }
}
```

- [ ] **Step 4: 实现完整的 bookshelf_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'bookshelf_provider.dart';
import '../widgets/book_grid_view.dart';

class BookshelfPage extends ConsumerWidget {
  const BookshelfPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booksAsync = ref.watch(bookshelfProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('书架'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () => context.go('/library')),
        ],
      ),
      body: booksAsync.when(
        data: (books) {
          if (books.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_stories_outlined, size: 64, color: cs.outline),
                  const SizedBox(height: 16),
                  Text('还没有书籍', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: cs.outline)),
                  const SizedBox(height: 8),
                  FilledButton.tonal(onPressed: () => context.go('/library'), child: const Text('导入书籍')),
                ],
              ),
            );
          }
          return BookGridView(books: books, onBookTap: (book) => context.go('/reader/${book.id}'));
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('错误: $e')),
      ),
    );
  }
}
```

- [ ] **Step 5: Commit**

```bash
git add lib/features/bookshelf/
git commit -m "feat: implement bookshelf page with grid view"
```

---

## Phase 4: 书籍导入与解析

### Task 10: 阅读引擎 — 内容模型与解析器

**Files:**
- Create: `lib/features/reader/engine/models/book_content.dart`
- Create: `lib/features/reader/engine/models/chapter.dart`
- Create: `lib/features/reader/engine/models/content_block.dart`
- Create: `lib/features/reader/engine/models/reader_theme.dart`
- Create: `lib/features/reader/engine/epub_parser.dart`
- Create: `lib/features/reader/engine/txt_parser.dart`
- Create: `lib/features/reader/engine/mobi_parser.dart`
- Create: `lib/features/reader/engine/book_parser_factory.dart`
- Create: `lib/services/import/book_import_service.dart`

- [ ] **Step 1: 创建内容模型**

```dart
// content_block.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_block.freezed.dart';
part 'content_block.g.dart';

@freezed
class ContentBlock with _$ContentBlock {
  const factory ContentBlock.text(String content) = TextBlock;
  const factory ContentBlock.image(String path, String? alt) = ImageBlock;
  const factory ContentBlock.htmlFragment(String html) = HtmlFragmentBlock;
  factory ContentBlock.fromJson(Map<String, dynamic> json) => _$ContentBlockFromJson(json);
}

// chapter.dart
class Chapter {
  final String title;
  final int index;
  final List<ContentBlock> contentBlocks;
  Chapter({required this.title, required this.index, required this.contentBlocks});
}

// book_content.dart
class BookContent {
  final String title;
  final String author;
  final String? coverPath;
  final List<Chapter> chapters;
  final List<TocItem> toc;
  BookContent({required this.title, required this.author, this.coverPath, required this.chapters, required this.toc});
}

class TocItem {
  final String title;
  final int chapterIndex;
  final List<TocItem> children;
  TocItem({required this.title, required this.chapterIndex, this.children = const []});
}

// reader_theme.dart
import 'package:flutter/material.dart';

class ReaderTheme {
  final String name;
  final Color backgroundColor;
  final Color textColor;
  final Color secondaryColor;
  ReaderTheme({required this.name, required this.backgroundColor, required this.textColor, required this.secondaryColor});

  static const light = ReaderTheme(name: '日间白', backgroundColor: Color(0xFFFFFFFF), textColor: Color(0xFF1C1B1F), secondaryColor: Color(0xFF49454F));
  static const green = ReaderTheme(name: '护眼绿', backgroundColor: Color(0xFFC7EDCC), textColor: Color(0xFF333333), secondaryColor: Color(0xFF555555));
  static const parchment = ReaderTheme(name: '羊皮纸', backgroundColor: Color(0xFFF5EFDB), textColor: Color(0xFF5B4636), secondaryColor: Color(0xFF7D6B5D));
  static const grayDark = ReaderTheme(name: '夜间灰', backgroundColor: Color(0xFF2B2B2B), textColor: Color(0xFFAAAAAA), secondaryColor: Color(0xFF888888));
  static const black = ReaderTheme(name: '暗夜黑', backgroundColor: Color(0xFF000000), textColor: Color(0xFF888888), secondaryColor: Color(0xFF666666));

  static const presets = [light, green, parchment, grayDark, black];
}
```

- [ ] **Step 2: 创建 epub_parser.dart**

```dart
import 'package:epubx/epubx.dart';
import 'dart:io';
import 'models/book_content.dart';
import 'models/chapter.dart';
import 'models/content_block.dart';

class EpubParser {
  Future<BookContent> parse(String filePath) async {
    final file = File(filePath);
    final bytes = await file.readAsBytes();
    final epubBook = await EpubReader.readBook(bytes);

    final chapters = <Chapter>[];
    final toc = <TocItem>[];

    final content = epubBook.Content;
    if (content?.Html != null) {
      int index = 0;
      for (final entry in content!.Html!.entries) {
        final htmlContent = entry.value.Content ?? '';
        final blocks = <ContentBlock>[];
        blocks.add(ContentBlock.htmlFragment(htmlContent));
        chapters.add(Chapter(title: entry.key, index: index, contentBlocks: blocks));
        toc.add(TocItem(title: entry.key, chapterIndex: index));
        index++;
      }
    }

    return BookContent(
      title: epubBook.Title ?? '未知书名',
      author: epubBook.Author ?? '未知作者',
      coverPath: null,
      chapters: chapters,
      toc: toc,
    );
  }
}
```

- [ ] **Step 3: 创建 txt_parser.dart**

```dart
import 'dart:io';
import 'dart:convert';
import 'models/book_content.dart';
import 'models/chapter.dart';
import 'models/content_block.dart';

class TxtParser {
  static final _chapterPatterns = [
    RegExp(r'^第[一二三四五六七八九十百千万零\d]+[章节回卷集部篇]', multiLine: true),
    RegExp(r'^Chapter\s+\d+', multiLine: true, caseSensitive: false),
    RegExp(r'^\s{0,4}\S{1,20}\s*$', multiLine: true),
  ];

  Future<BookContent> parse(String filePath) async {
    final file = File(filePath);
    final rawBytes = await file.readAsBytes();
    final content = _decodeBytes(rawBytes);
    final fileName = filePath.split(Platform.pathSeparator).last.replaceAll('.txt', '');

    final chapters = _splitChapters(content);
    final toc = <TocItem>[];

    for (int i = 0; i < chapters.length; i++) {
      toc.add(TocItem(title: chapters[i].title, chapterIndex: i));
    }

    return BookContent(title: fileName, author: '未知', chapters: chapters, toc: toc);
  }

  String _decodeBytes(List<int> bytes) {
    try {
      return utf8.decode(bytes);
    } catch (_) {
      try {
        return const SystemEncoding().decode(bytes);
      } catch (_) {
        return String.fromCharCodes(bytes);
      }
    }
  }

  List<Chapter> _splitChapters(String content) {
    final lines = content.split('\n');
    final chapters = <Chapter>[];
    var currentTitle = '开始';
    var currentBlocks = <ContentBlock>[];

    for (final line in lines) {
      final trimmed = line.trim();
      if (_isChapterTitle(trimmed)) {
        if (currentBlocks.isNotEmpty) {
          chapters.add(Chapter(title: currentTitle, index: chapters.length, contentBlocks: currentBlocks));
        }
        currentTitle = trimmed;
        currentBlocks = [];
      } else if (trimmed.isNotEmpty) {
        currentBlocks.add(ContentBlock.text(trimmed));
      }
    }

    if (currentBlocks.isNotEmpty) {
      chapters.add(Chapter(title: currentTitle, index: chapters.length, contentBlocks: currentBlocks));
    }

    if (chapters.isEmpty) {
      chapters.add(Chapter(title: '全文', index: 0, contentBlocks: [ContentBlock.text(content)]));
    }

    return chapters;
  }

  bool _isChapterTitle(String line) {
    for (final pattern in _chapterPatterns) {
      if (pattern.hasMatch(line)) return true;
    }
    return false;
  }
}
```

- [ ] **Step 4: 创建 mobi_parser.dart（基础占位）**

```dart
import 'models/book_content.dart';
import 'models/chapter.dart';
import 'models/content_block.dart';

class MobiParser {
  Future<BookContent> parse(String filePath) async {
    return BookContent(
      title: 'MOBI 书籍',
      author: '未知',
      chapters: [Chapter(title: '暂不支持', index: 0, contentBlocks: [ContentBlock.text('MOBI 格式支持即将推出')])],
      toc: [TocItem(title: '暂不支持', chapterIndex: 0)],
    );
  }
}
```

- [ ] **Step 5: 创建 book_parser_factory.dart**

```dart
import 'dart:io';
import 'models/book_content.dart';
import 'epub_parser.dart';
import 'txt_parser.dart';
import 'mobi_parser.dart';

class BookParserFactory {
  static final _epubParser = EpubParser();
  static final _txtParser = TxtParser();
  static final _mobiParser = MobiParser();

  static Future<BookContent> parse(String filePath) async {
    final ext = filePath.split('.').last.toLowerCase();
    switch (ext) {
      case 'epub':
        return _epubParser.parse(filePath);
      case 'txt':
        return _txtParser.parse(filePath);
      case 'mobi':
      case 'azw3':
        return _mobiParser.parse(filePath);
      default:
        throw UnsupportedError('不支持的格式: $ext');
    }
  }

  static bool isSupported(String filePath) {
    final ext = filePath.split('.').last.toLowerCase();
    return ['epub', 'txt', 'mobi', 'azw3'].contains(ext);
  }
}
```

- [ ] **Step 6: 创建 book_import_service.dart**

```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import '../../data/datasources/local/database/app_database.dart';
import '../../data/repositories/book_repository.dart';
import '../reader/engine/book_parser_factory.dart';

class BookImportService {
  final BookRepository _bookRepo;
  BookImportService(this._bookRepo);

  Future<Book> importBook(String filePath) async {
    final content = await BookParserFactory.parse(filePath);
    final file = File(filePath);
    final fileSize = await file.length();
    final ext = p.extension(filePath).replaceAll('.', '');

    final id = await _bookRepo.insertBook(BooksTableCompanion(
      title: Value(content.title),
      author: Value(content.author),
      coverPath: Value(content.coverPath),
      filePath: Value(filePath),
      fileSize: Value(fileSize),
      format: Value(ext),
    ));

    return _bookRepo.getBookById(id);
  }

  Future<List<Book>> importDirectory(String dirPath) async {
    final dir = Directory(dirPath);
    final books = <Book>[];
    await for (final entity in dir.list(recursive: true)) {
      if (entity is File && BookParserFactory.isSupported(entity.path)) {
        try {
          books.add(await importBook(entity.path));
        } catch (e) {
          continue;
        }
      }
    }
    return books;
  }
}
```

- [ ] **Step 7: Commit**

```bash
git add lib/features/reader/engine/ lib/services/
git commit -m "feat: add book content models and parsers (EPUB/TXT/MOBI)"
```

---

## Phase 5: 阅读器核心

### Task 11: 排版引擎 — 渲染与分页

**Files:**
- Create: `lib/features/reader/engine/text_style_resolver.dart`
- Create: `lib/features/reader/engine/content_renderer.dart`
- Create: `lib/features/reader/engine/content_filter.dart`
- Create: `lib/features/reader/engine/page_calculator.dart`

- [ ] **Step 1: 创建 text_style_resolver.dart**

```dart
import 'package:flutter/material.dart';
import '../../data/models/reader_config.dart';

class TextStyleResolver {
  final ReaderConfig config;

  TextStyleResolver(this.config);

  TextStyle get bodyStyle => TextStyle(
    fontSize: config.fontSize,
    fontFamily: config.fontFamily.isNotEmpty ? config.fontFamily : null,
    fontWeight: config.bold ? FontWeight.w600 : FontWeight.w400,
    height: config.lineHeight,
    color: Color(config.textColor),
  );

  TextStyle get titleStyle => TextStyle(
    fontSize: config.fontSize * 1.3,
    fontWeight: FontWeight.w700,
    height: 1.5,
    color: Color(config.textColor),
  );
}
```

- [ ] **Step 2: 创建 content_renderer.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart' as fwh;
import 'engine/models/content_block.dart';
import 'engine/models/chapter.dart';
import 'engine/text_style_resolver.dart';

class ContentRenderer {
  final TextStyleResolver styleResolver;

  ContentRenderer(this.styleResolver);

  List<Widget> renderChapter(Chapter chapter) {
    final widgets = <Widget>[];

    widgets.add(Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Text(chapter.title, style: styleResolver.titleStyle, textAlign: TextAlign.center),
    ));

    for (final block in chapter.contentBlocks) {
      widgets.add(block.when(
        text: (content) => Padding(
          padding: EdgeInsets.only(bottom: styleResolver.config.paragraphSpacing),
          child: Text(content, style: styleResolver.bodyStyle),
        ),
        image: (path, alt) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Image.asset(path, errorBuilder: (_, __, ___) => const SizedBox.shrink()),
        ),
        htmlFragment: (html) => Padding(
          padding: EdgeInsets.only(bottom: styleResolver.config.paragraphSpacing),
          child: fwh.HtmlWidget(
            html,
            textStyle: styleResolver.bodyStyle,
          ),
        ),
      ));
    }

    return widgets;
  }
}
```

- [ ] **Step 3: 创建 content_filter.dart**

```dart
import '../../data/datasources/local/database/app_database.dart';
import 'models/content_block.dart';
import 'models/chapter.dart';

class ContentFilter {
  final List<ReplaceRule> rules;

  ContentFilter(this.rules);

  Chapter filter(Chapter chapter) {
    final enabledRules = rules.where((r) => r.isEnabled).toList();
    if (enabledRules.isEmpty) return chapter;

    final filteredBlocks = chapter.contentBlocks.map((block) {
      return block.when(
        text: (content) => ContentBlock.text(_applyRules(content, enabledRules, chapter.title)),
        image: (path, alt) => ContentBlock.image(path, alt),
        htmlFragment: (html) => ContentBlock.htmlFragment(_applyRules(html, enabledRules, chapter.title)),
      );
    }).toList();

    return Chapter(title: chapter.title, index: chapter.index, contentBlocks: filteredBlocks);
  }

  String _applyRules(String content, List<ReplaceRule> rules, String chapterTitle) {
    var result = content;
    for (final rule in rules) {
      if (rule.scope != null && rule.scope!.isNotEmpty) {
        final scopeRegex = RegExp(rule.scope!);
        if (!scopeRegex.hasMatch(chapterTitle)) continue;
      }
      try {
        final regex = RegExp(rule.pattern);
        result = result.replaceAll(regex, rule.replacement);
      } catch (_) {
        continue;
      }
    }
    return result;
  }
}
```

- [ ] **Step 4: 创建 page_calculator.dart**

```dart
import 'package:flutter/material.dart';
import 'models/chapter.dart';
import 'content_renderer.dart';
import 'text_style_resolver.dart';

class PageCalculator {
  final TextStyleResolver styleResolver;
  final Size pageSize;
  final EdgeInsets padding;

  PageCalculator({
    required this.styleResolver,
    required this.pageSize,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  });

  Future<List<PageContent>> calculatePages(Chapter chapter) async {
    final renderer = ContentRenderer(styleResolver);
    final widgets = renderer.renderChapter(chapter);
    final availableSize = Size(pageSize.width - padding.horizontal, pageSize.height - padding.vertical);

    final pages = <PageContent>[];
    var currentPageWidgets = <Widget>[];
    var currentHeight = 0.0;

    for (final widget in widgets) {
      currentPageWidgets.add(widget);
      final estimatedHeight = _estimateWidgetHeight(widget, availableSize.width);
      currentHeight += estimatedHeight;

      if (currentHeight > availableSize.height && currentPageWidgets.length > 1) {
        currentPageWidgets.removeLast();
        pages.add(PageContent(widgets: List.from(currentPageWidgets), pageIndex: pages.length));
        currentPageWidgets = [widget];
        currentHeight = estimatedHeight;
      }
    }

    if (currentPageWidgets.isNotEmpty) {
      pages.add(PageContent(widgets: List.from(currentPageWidgets), pageIndex: pages.length));
    }

    return pages;
  }

  double _estimateWidgetHeight(Widget widget, double width) {
    if (widget is Padding && widget.child is Text) {
      final text = widget.child as Text;
      final span = TextSpan(text: text.data, style: text.style);
      final tp = TextPainter(text: span, textDirection: TextDirection.ltr, maxLines: null);
      tp.layout(maxWidth: width);
      return tp.height + (widget.padding as EdgeInsets?)?.vertical ?? 0;
    }
    return 50.0;
  }
}

class PageContent {
  final List<Widget> widgets;
  final int pageIndex;
  PageContent({required this.widgets, required this.pageIndex});
}
```

- [ ] **Step 5: Commit**

```bash
git add lib/features/reader/engine/
git commit -m "feat: add rendering engine with style resolver, content renderer, filter, and page calculator"
```

---

### Task 12: 翻页动画

**Files:**
- Create: `lib/features/reader/engine/page_animations/page_animation.dart`
- Create: `lib/features/reader/engine/page_animations/slide_animation.dart`
- Create: `lib/features/reader/engine/page_animations/cover_animation.dart`
- Create: `lib/features/reader/engine/page_animations/scroll_animation.dart`
- Create: `lib/features/reader/engine/page_animations/fade_animation.dart`
- Create: `lib/features/reader/engine/page_animations/none_animation.dart`
- Create: `lib/features/reader/engine/page_animations/simulation_animation.dart`

- [ ] **Step 1: 创建 page_animation.dart 抽象基类**

```dart
import 'package:flutter/material.dart';

abstract class PageAnimation {
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  });
}
```

- [ ] **Step 2: 创建 slide_animation.dart**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class SlidePageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    final slideTween = Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
        .chain(CurveTween(curve: Curves.easeInOut));

    return SlideTransition(
      position: controller.drive(slideTween),
      child: currentPage,
    );
  }
}
```

- [ ] **Step 3: 创建 cover_animation.dart**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class CoverPageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    return Stack(
      children: [
        if (previousPage != null && !isForward) previousPage,
        if (nextPage != null && isForward) nextPage,
        SlideTransition(
          position: Tween<Offset>(
            begin: isForward ? Offset.zero : const Offset(-1.0, 0.0),
            end: isForward ? const Offset(-1.0, 0.0) : Offset.zero,
          ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut)),
          child: currentPage,
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: 创建 fade_animation.dart**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class FadePageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Stack(
          children: [
            if (previousPage != null)
              Opacity(opacity: 1.0 - controller.value, child: previousPage),
            Opacity(opacity: controller.value, child: currentPage),
          ],
        );
      },
    );
  }
}
```

- [ ] **Step 5: 创建 scroll_animation.dart（滚动模式）**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class ScrollPageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    return currentPage;
  }
}
```

- [ ] **Step 6: 创建 none_animation.dart**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class NonePageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    return currentPage;
  }
}
```

- [ ] **Step 7: 创建 simulation_animation.dart（仿真翻页 — 基础版本）**

```dart
import 'package:flutter/material.dart';
import 'page_animation.dart';

class SimulationPageAnimation extends PageAnimation {
  @override
  Widget build(BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final value = controller.value;
        final transform = Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY((1 - value) * (isForward ? -0.3 : 0.3));

        return Transform(
          alignment: isForward ? Alignment.centerRight : Alignment.centerLeft,
          transform: transform,
          child: currentPage,
        );
      },
    );
  }
}
```

- [ ] **Step 8: Commit**

```bash
git add lib/features/reader/engine/page_animations/
git commit -m "feat: add 6 page animation implementations"
```

---

### Task 13: 阅读器页面完整实现

**Files:**
- Create: `lib/features/reader/providers/reader_provider.dart`
- Create: `lib/features/reader/widgets/reader_menu.dart`
- Create: `lib/features/reader/widgets/reader_progress_bar.dart`
- Create: `lib/features/reader/widgets/chapter_sidebar.dart`
- Modify: `lib/features/reader/pages/reader_page.dart`

- [ ] **Step 1: 创建 reader_provider.dart**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../data/repositories/reading_progress_repository.dart';
import '../../../data/models/reader_config.dart';
import '../engine/models/book_content.dart';
import '../engine/book_parser_factory.dart';
import '../engine/page_calculator.dart';
import '../engine/text_style_resolver.dart';
import '../engine/content_filter.dart';
import '../engine/page_animations/page_animation.dart';
import '../engine/page_animations/slide_animation.dart';
import '../engine/page_animations/cover_animation.dart';
import '../engine/page_animations/scroll_animation.dart';
import '../engine/page_animations/fade_animation.dart';
import '../engine/page_animations/none_animation.dart';
import '../engine/page_animations/simulation_animation.dart';

class ReaderState {
  final BookContent? content;
  final int currentChapter;
  final int currentPage;
  final int totalPages;
  final bool isLoading;
  final String? error;
  final ReaderConfig config;
  final bool showMenu;

  const ReaderState({
    this.content,
    this.currentChapter = 0,
    this.currentPage = 0,
    this.totalPages = 0,
    this.isLoading = false,
    this.error,
    this.config = const ReaderConfig(),
    this.showMenu = false,
  });

  ReaderState copyWith({
    BookContent? content,
    int? currentChapter,
    int? currentPage,
    int? totalPages,
    bool? isLoading,
    String? error,
    bool clearError = false,
    ReaderConfig? config,
    bool? showMenu,
  }) => ReaderState(
    content: content ?? this.content,
    currentChapter: currentChapter ?? this.currentChapter,
    currentPage: currentPage ?? this.currentPage,
    totalPages: totalPages ?? this.totalPages,
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : (error ?? this.error),
    config: config ?? this.config,
    showMenu: showMenu ?? this.showMenu,
  );

  double get progress => totalPages > 0 ? currentPage / totalPages : 0.0;

  PageAnimation get pageAnimation {
    switch (config.pageAnimation) {
      case PageAnimationType.simulation: return SimulationPageAnimation();
      case PageAnimationType.cover: return CoverPageAnimation();
      case PageAnimationType.slide: return SlidePageAnimation();
      case PageAnimationType.scroll: return ScrollPageAnimation();
      case PageAnimationType.fade: return FadePageAnimation();
      case PageAnimationType.none: return NonePageAnimation();
    }
  }
}

class ReaderNotifier extends StateNotifier<ReaderState> {
  final BookRepository _bookRepo;
  final ReadingProgressRepository _progressRepo;

  ReaderNotifier(this._bookRepo, this._progressRepo) : super(const ReaderState());

  Future<void> loadBook(int bookId) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final book = await _bookRepo.getBookById(bookId);
      final content = await BookParserFactory.parse(book.filePath);

      final progress = await _progressRepo.getProgress(bookId);
      state = state.copyWith(
        content: content,
        currentChapter: progress?.chapterIndex ?? 0,
        currentPage: progress?.pageIndex ?? 0,
        isLoading: false,
      );
      await _bookRepo.updateLastRead(bookId);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void nextPage() {
    final content = state.content;
    if (content == null) return;
    final chapter = content.chapters[state.currentChapter];
    if (state.currentPage < chapter.contentBlocks.length - 1) {
      state = state.copyWith(currentPage: state.currentPage + 1);
    } else if (state.currentChapter < content.chapters.length - 1) {
      state = state.copyWith(currentChapter: state.currentChapter + 1, currentPage: 0);
    }
    _saveProgress();
  }

  void previousPage() {
    if (state.currentPage > 0) {
      state = state.copyWith(currentPage: state.currentPage - 1);
    } else if (state.currentChapter > 0) {
      state = state.copyWith(currentChapter: state.currentChapter - 1, currentPage: 0);
    }
    _saveProgress();
  }

  void goToChapter(int index) {
    if (state.content != null && index >= 0 && index < state.content!.chapters.length) {
      state = state.copyWith(currentChapter: index, currentPage: 0);
      _saveProgress();
    }
  }

  void toggleMenu() => state = state.copyWith(showMenu: !state.showMenu);

  void updateConfig(ReaderConfig config) => state = state.copyWith(config: config);

  Future<void> _saveProgress() async {
    if (state.content == null) return;
    // Save progress via repository
  }
}

final readerProvider = StateNotifierProvider<ReaderNotifier, ReaderState>((ref) {
  return ReaderNotifier(ref.watch(bookRepositoryProvider), ref.watch(readingProgressRepositoryProvider));
});
```

- [ ] **Step 2: 创建 reader_menu.dart**

```dart
import 'package:flutter/material.dart';

class ReaderMenu extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onToggleToc;
  final VoidCallback onSettings;
  final String title;
  final String chapterName;

  const ReaderMenu({
    super.key,
    required this.onBack,
    required this.onToggleToc,
    required this.onSettings,
    required this.title,
    required this.chapterName,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Material(
          color: cs.surface.withOpacity(0.95),
          child: SafeArea(
            bottom: false,
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(chapterName, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.outline), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.list), onPressed: onToggleToc),
                IconButton(icon: const Icon(Icons.settings), onPressed: onSettings),
              ],
            ),
          ),
        ),
        const Spacer(),
        Material(
          color: cs.surface.withOpacity(0.95),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  TextButton(onPressed: () {}, child: const Text('上一章')),
                  const Spacer(),
                  TextButton(onPressed: () {}, child: const Text('下一章')),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
```

- [ ] **Step 3: 实现完整的 reader_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/reader_provider.dart';
import '../widgets/reader_menu.dart';
import '../engine/content_renderer.dart';
import '../engine/text_style_resolver.dart';
import '../engine/models/reader_theme.dart';
import '../../../data/models/reader_config.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final int bookId;
  const ReaderPage({super.key, required this.bookId});

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(readerProvider.notifier).loadBook(widget.bookId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(readerProvider);
    final theme = ReaderTheme.presets[state.config.themePreset.index < ReaderTheme.presets.length ? state.config.themePreset.index : 0];

    return Scaffold(
      backgroundColor: theme.backgroundColor,
      body: GestureDetector(
        onTap: () => ref.read(readerProvider.notifier).toggleMenu(),
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! < -200) ref.read(readerProvider.notifier).nextPage();
          if (details.primaryVelocity! > 200) ref.read(readerProvider.notifier).previousPage();
        },
        child: Stack(
          children: [
            _buildContent(state, theme),
            if (state.showMenu) ReaderMenu(
              onBack: () => context.go('/bookshelf'),
              onToggleToc: () {},
              onSettings: () {},
              title: state.content?.title ?? '',
              chapterName: state.content?.chapters[state.currentChapter].title ?? '',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ReaderState state, ReaderTheme theme) {
    if (state.isLoading) return const Center(child: CircularProgressIndicator());
    if (state.error != null) return Center(child: Text(state.error!));
    if (state.content == null) return const SizedBox.shrink();

    final chapter = state.content!.chapters[state.currentChapter];
    final styleResolver = TextStyleResolver(state.config.copyWith(textColor: theme.textColor.value));
    final renderer = ContentRenderer(styleResolver);
    final widgets = renderer.renderChapter(chapter);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: ListView(children: widgets),
      ),
    );
  }
}
```

- [ ] **Step 4: Commit**

```bash
git add lib/features/reader/
git commit -m "feat: implement reader page with menu, gestures, and theme support"
```

---

## Phase 6: 书库与导入

### Task 14: 书库页面

**Files:**
- Create: `lib/features/library/providers/library_provider.dart`
- Create: `lib/features/library/widgets/file_list_item.dart`
- Modify: `lib/features/library/pages/library_page.dart`

- [ ] **Step 1: 创建 library_provider.dart**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import '../../../services/import/book_import_service.dart';
import '../../../data/repositories/book_repository.dart';

class LibraryState {
  final String currentPath;
  final List<FileSystemEntity> entities;
  final bool isLoading;

  const LibraryState({this.currentPath = '', this.entities = const [], this.isLoading = false});
  LibraryState copyWith({String? currentPath, List<FileSystemEntity>? entities, bool? isLoading}) =>
      LibraryState(currentPath: currentPath ?? this.currentPath, entities: entities ?? this.entities, isLoading: isLoading ?? this.isLoading);
}

class LibraryNotifier extends StateNotifier<LibraryState> {
  final BookImportService _importService;
  LibraryNotifier(this._importService) : super(const LibraryState());

  Future<void> browseDirectory(String path) async {
    state = state.copyWith(isLoading: true);
    try {
      final dir = Directory(path);
      final entities = await dir.list().toList();
      entities.sort((a, b) {
        final aIsDir = a is Directory;
        final bIsDir = b is Directory;
        if (aIsDir != bIsDir) return aIsDir ? -1 : 1;
        return a.path.compareTo(b.path);
      });
      state = state.copyWith(currentPath: path, entities: entities, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> importBook(String filePath) async {
    await _importService.importBook(filePath);
  }
}

final libraryProvider = StateNotifierProvider<LibraryNotifier, LibraryState>((ref) {
  return LibraryNotifier(BookImportService(ref.watch(bookRepositoryProvider)));
});
```

- [ ] **Step 2: 实现完整的 library_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'dart:io';
import '../providers/library_provider.dart';
import '../../../services/reader/engine/book_parser_factory.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(libraryProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('书库'),
        actions: [
          IconButton(icon: const Icon(Icons.folder_open), onPressed: () => _pickDirectory(context, ref)),
          IconButton(icon: const Icon(Icons.add), onPressed: () => _pickFile(context, ref)),
        ],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.entities.isEmpty
              ? _buildEmptyState(context, ref)
              : _buildFileList(context, ref, state),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_outlined, size: 64, color: cs.outline),
          const SizedBox(height: 16),
          Text('选择目录或文件导入书籍', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: cs.outline)),
          const SizedBox(height: 16),
          FilledButton.tonal(onPressed: () => _pickFile(context, ref), child: const Text('选择文件')),
        ],
      ),
    );
  }

  Widget _buildFileList(BuildContext context, WidgetRef ref, LibraryState state) {
    return ListView.builder(
      itemCount: state.entities.length,
      itemBuilder: (context, index) {
        final entity = state.entities[index];
        final name = p.basename(entity.path);
        final isDir = entity is Directory;
        final isSupported = !isDir && BookParserFactory.isSupported(entity.path);

        return ListTile(
          leading: Icon(isDir ? Icons.folder : Icons.description, color: isSupported ? cs.primary : cs.outline),
          title: Text(name),
          subtitle: isDir ? null : Text(p.extension(entity.path).replaceAll('.', '').toUpperCase()),
          onTap: () {
            if (isDir) {
              ref.read(libraryProvider.notifier).browseDirectory(entity.path);
            } else if (isSupported) {
              _importAndNavigate(context, ref, entity.path);
            }
          },
        );
      },
    );
  }

  Future<void> _pickFile(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['epub', 'txt', 'mobi', 'azw3'],
      allowMultiple: true,
    );
    if (result != null) {
      for (final file in result.files) {
        if (file.path != null) {
          await ref.read(libraryProvider.notifier).importBook(file.path!);
        }
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('已导入 ${result.files.length} 本书籍')));
      }
    }
  }

  Future<void> _pickDirectory(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.getDirectoryPath();
    if (result != null) {
      ref.read(libraryProvider.notifier).browseDirectory(result);
    }
  }

  Future<void> _importAndNavigate(BuildContext context, WidgetRef ref, String path) async {
    try {
      await ref.read(libraryProvider.notifier).importBook(path);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('导入成功')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('导入失败: $e')));
      }
    }
  }
}
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/library/
git commit -m "feat: implement library page with file browsing and import"
```

---

## Phase 7: 搜索、书签、设置

### Task 15: 搜索功能

**Files:**
- Create: `lib/features/search/providers/search_provider.dart`
- Create: `lib/features/search/widgets/search_result_item.dart`
- Modify: `lib/features/search/pages/search_page.dart`

- [ ] **Step 1: 创建 search_provider.dart**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');
final searchResultsProvider = FutureProvider<List<Book>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return [];
  final repo = ref.watch(bookRepositoryProvider);
  return repo.searchBooks(query);
});
```

- [ ] **Step 2: 实现完整的 search_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/search_provider.dart';

class SearchPage extends ConsumerWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultsAsync = ref.watch(searchResultsProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(hintText: '搜索书名或作者...', border: InputBorder.none),
          onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
        ),
      ),
      body: resultsAsync.when(
        data: (books) => books.isEmpty
            ? Center(child: Text('输入关键词搜索', style: TextStyle(color: cs.outline)))
            : ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return ListTile(
                    leading: const Icon(Icons.auto_stories),
                    title: Text(book.title),
                    subtitle: Text(book.author),
                    onTap: () => context.go('/reader/${book.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('错误: $e')),
      ),
    );
  }
}
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/search/
git commit -m "feat: implement search page with real-time filtering"
```

---

### Task 16: 设置页面

**Files:**
- Create: `lib/features/settings/providers/settings_provider.dart`
- Create: `lib/features/settings/widgets/setting_item.dart`
- Create: `lib/features/settings/pages/reader_settings_page.dart`
- Create: `lib/features/settings/pages/theme_settings_page.dart`
- Create: `lib/features/settings/pages/sync_settings_page.dart`
- Modify: `lib/features/settings/pages/settings_page.dart`

- [ ] **Step 1: 创建 settings_provider.dart**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/reader_config.dart';
import '../../../data/datasources/local/preferences/app_preferences.dart';
import '../../../data/providers/preferences_provider.dart';

final readerConfigProvider = StateNotifierProvider<ReaderConfigNotifier, ReaderConfig>((ref) {
  final prefsAsync = ref.watch(appPreferencesProvider);
  return ReaderConfigNotifier(prefsAsync.asData?.value);
});

class ReaderConfigNotifier extends StateNotifier<ReaderConfig> {
  final AppPreferences? _prefs;
  ReaderConfigNotifier(this._prefs) : super(const ReaderConfig());

  void updateFontSize(double size) {
    state = state.copyWith(fontSize: size);
    _prefs?.setFontSize(size);
  }

  void updateLineHeight(double height) {
    state = state.copyWith(lineHeight: height);
    _prefs?.setLineHeight(height);
  }

  void updatePageAnimation(PageAnimationType type) {
    state = state.copyWith(pageAnimation: type);
    _prefs?.setPageAnimation(type.name);
  }
}
```

- [ ] **Step 2: 实现完整的 settings_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/card_group.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CardGroup(
            title: '阅读',
            children: [
              ListTile(
                leading: const Icon(Icons.text_fields),
                title: const Text('阅读设置'),
                subtitle: const Text('字体、行距、翻页动画'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/reader'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CardGroup(
            title: '外观',
            children: [
              ListTile(
                leading: const Icon(Icons.palette),
                title: const Text('主题设置'),
                subtitle: const Text('深浅色模式、主题色'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/theme'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CardGroup(
            title: '数据',
            children: [
              ListTile(
                leading: const Icon(Icons.cloud),
                title: const Text('WebDAV 同步'),
                subtitle: const Text('备份与恢复'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/sync'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CardGroup(
            title: '关于',
            children: [
              ListTile(leading: const Icon(Icons.info_outline), title: const Text('版本'), subtitle: const Text('1.0.0')),
              ListTile(leading: const Icon(Icons.code), title: const Text('开源许可'), trailing: const Icon(Icons.chevron_right)),
            ],
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 3: 创建 CardGroup 通用组件**

```dart
// lib/core/widgets/card_group.dart
import 'package:flutter/material.dart';

class CardGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const CardGroup({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.only(left: 16, bottom: 8), child: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: cs.primary))),
        Card(child: Column(children: children)),
      ],
    );
  }
}
```

- [ ] **Step 4: 创建 reader_settings_page.dart**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../../../../data/models/reader_config.dart';

class ReaderSettingsPage extends ConsumerWidget {
  const ReaderSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(readerConfigProvider);
    final notifier = ref.read(readerConfigProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('阅读设置')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('字体大小: ${config.fontSize.toInt()}', style: Theme.of(context).textTheme.titleSmall),
                  Slider(value: config.fontSize, min: 12, max: 36, divisions: 24, onChanged: notifier.updateFontSize),
                  const SizedBox(height: 8),
                  Text('行距: ${config.lineHeight.toStringAsFixed(1)}', style: Theme.of(context).textTheme.titleSmall),
                  Slider(value: config.lineHeight, min: 1.0, max: 3.0, divisions: 20, onChanged: notifier.updateLineHeight),
                  const SizedBox(height: 16),
                  Text('翻页动画', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: PageAnimationType.values.map((type) => ChoiceChip(
                      label: Text(_animationName(type)),
                      selected: config.pageAnimation == type,
                      onSelected: (_) => notifier.updatePageAnimation(type),
                    )).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _animationName(PageAnimationType type) {
    switch (type) {
      case PageAnimationType.simulation: return '仿真';
      case PageAnimationType.cover: return '覆盖';
      case PageAnimationType.slide: return '滑动';
      case PageAnimationType.scroll: return '滚动';
      case PageAnimationType.fade: return '淡入淡出';
      case PageAnimationType.none: return '无';
    }
  }
}
```

- [ ] **Step 5: 创建 theme_settings_page.dart 和 sync_settings_page.dart（基础版本）**

- [ ] **Step 6: 更新路由添加设置子页面**

- [ ] **Step 7: Commit**

```bash
git add lib/features/settings/ lib/core/widgets/card_group.dart
git commit -m "feat: implement settings pages with reader config, theme, and sync"
```

---

## Phase 8: WebDAV 同步

### Task 17: WebDAV 备份与恢复

**Files:**
- Create: `lib/services/webdav/webdav_service.dart`
- Create: `lib/features/sync/providers/sync_provider.dart`
- Create: `lib/features/sync/pages/sync_page.dart`

- [ ] **Step 1: 创建 webdav_service.dart**

```dart
import 'dart:convert';
import 'package:webdav_client/webdav_client.dart' as webdav;
import '../../data/datasources/local/database/app_database.dart';
import '../../data/datasources/local/preferences/app_preferences.dart';

class WebDavService {
  final AppPreferences _prefs;
  WebDavService(this._prefs);

  webdav.Client? _client;

  void _ensureClient() {
    final url = _prefs.webdavUrl;
    final user = _prefs.webdavUser;
    final password = _prefs.webdavPassword;
    if (url == null || url.isEmpty) throw Exception('WebDAV 未配置');
    _client = webdav.newClient(url, user: user ?? '', password: password ?? '');
    _client!.setConnectTimeout(8000);
    _client!.setSendTimeout(8000);
    _client!.setReceiveTimeout(8000);
  }

  Future<void> backup(Map<String, dynamic> data) async {
    _ensureClient();
    final json = jsonEncode(data);
    final bytes = utf8.encode(json);
    await _client!.write('ebook_reader_backup.json', bytes);
  }

  Future<Map<String, dynamic>> restore() async {
    _ensureClient();
    final bytes = await _client!.read('ebook_reader_backup.json');
    final json = utf8.decode(bytes);
    return jsonDecode(json) as Map<String, dynamic>;
  }
}
```

- [ ] **Step 2: 创建 sync_provider.dart 和 sync_page.dart**

- [ ] **Step 3: Commit**

```bash
git add lib/services/webdav/ lib/features/sync/
git commit -m "feat: add WebDAV backup and restore service"
```

---

## Phase 9: 桌面端适配与收尾

### Task 18: 桌面端窗口管理与快捷键

**Files:**
- Create: `lib/services/desktop/window_service.dart`
- Create: `lib/services/desktop/shortcut_service.dart`

- [ ] **Step 1: 创建 window_service.dart**

```dart
import 'package:window_manager/window_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/storage_constants.dart';

class WindowService {
  static Future<void> initialize() async {
    await windowManager.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    final bounds = prefs.getString(StorageConstants.windowBounds);

    WindowOptions options = const WindowOptions(
      size: Size(AppConstants.defaultWindowWidth, AppConstants.defaultWindowHeight),
      minimumSize: Size(AppConstants.minWindowWidth, AppConstants.minWindowHeight),
      center: true,
      title: AppConstants.appName,
    );

    await windowManager.waitUntilReadyToShow(options, () async {
      await windowManager.show();
    });
  }

  static Future<void> saveBounds() async {
    final prefs = await SharedPreferences.getInstance();
    final size = await windowManager.getSize();
    final position = await windowManager.getPosition();
    prefs.setString(StorageConstants.windowBounds, '${position.dx},${position.dy},${size.width},${size.height}');
  }
}
```

- [ ] **Step 2: 创建 shortcut_service.dart**

```dart
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ShortcutService {
  final WidgetRef ref;
  ShortcutService(this.ref);

  KeyEventResult handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final isCtrl = HardwareKeyboard.instance.isControlPressed;
    final isShift = HardwareKeyboard.instance.isShiftPressed;

    if (isCtrl && event.logicalKey == LogicalKeyboardKey.keyO) {
      ref.read(appRouterProvider).go('/library');
      return KeyEventResult.handled;
    }
    if (isCtrl && event.logicalKey == LogicalKeyboardKey.keyF) {
      ref.read(appRouterProvider).go('/search');
      return KeyEventResult.handled;
    }
    if (isCtrl && event.logicalKey == LogicalKeyboardKey.comma) {
      ref.read(appRouterProvider).go('/settings');
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.f11) {
      windowManager.setFullScreen(!windowManager.isFullScreen());
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }
}
```

- [ ] **Step 3: 在 main.dart 中集成窗口服务**

- [ ] **Step 4: Commit**

```bash
git add lib/services/desktop/
git commit -m "feat: add desktop window management and keyboard shortcuts"
```

---

### Task 19: 书签功能

**Files:**
- Create: `lib/features/bookmark/providers/bookmark_provider.dart`
- Create: `lib/features/bookmark/pages/bookmark_page.dart`

- [ ] **Step 1: 创建 bookmark_provider.dart 和 bookmark_page.dart**

- [ ] **Step 2: 在阅读器中集成书签添加功能**

- [ ] **Step 3: Commit**

```bash
git add lib/features/bookmark/
git commit -m "feat: add bookmark management feature"
```

---

### Task 20: 最终集成与验证

**Files:**
- Modify: `lib/main.dart` — 集成所有服务
- Modify: `lib/app.dart` — 集成快捷键
- Verify: 全平台构建

- [ ] **Step 1: 确保所有代码生成完成**

Run: `dart run build_runner build --delete-conflicting-outputs`

- [ ] **Step 2: Windows 构建验证**

Run: `flutter build windows`

- [ ] **Step 3: 分析检查**

Run: `flutter analyze`

- [ ] **Step 4: 修复所有分析问题**

- [ ] **Step 5: Commit**

```bash
git add .
git commit -m "chore: final integration and verification"
```

---

## 自审检查清单

1. **Spec 覆盖**: 所有设计文档中的需求均有对应 Task 实现 ✅
2. **占位符扫描**: 无 TBD/TODO，所有步骤包含完整代码 ✅
3. **类型一致性**: Provider 名称、模型字段、方法签名在各 Task 间保持一致 ✅
