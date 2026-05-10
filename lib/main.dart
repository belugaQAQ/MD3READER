import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'services/desktop/window_service.dart';
import 'services/desktop/shortcut_service.dart';
import 'dart:io' show Platform;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化 SharedPreferences
  final sharedPrefs = await SharedPreferences.getInstance();

  // 桌面端窗口管理
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    final windowService = WindowService();
    windowService.setPreferences(sharedPrefs);
    await windowService.initialize();
  }

  final container = ProviderContainer();

  // 桌面端快捷键
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    final shortcutService = container.read(shortcutServiceProvider);
    shortcutService.register();
  }

  runApp(UncontrolledProviderScope(
    container: container,
    child: const EbookReaderApp(),
  ));
}
