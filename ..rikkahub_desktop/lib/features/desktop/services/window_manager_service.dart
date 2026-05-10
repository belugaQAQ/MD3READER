import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import '../../../core/utils/logger.dart';

class WindowManagerService {
  static const double minWidth = 800.0;
  static const double minHeight = 600.0;
  static const String windowStateKey = 'window_state';

  static bool _initialized = false;

  /// 初始化窗口管理器
  static Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    await windowManager.ensureInitialized();

    final windowOptions = WindowOptions(
      size: const Size(1200, 800),
      minimumSize: const Size(minWidth, minHeight),
      center: true,
      backgroundColor: Colors.transparent,
      skipTaskbar: false,
      titleBarStyle: TitleBarStyle.normal,
    );

    await windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
      await _restoreWindowState();
    });

    windowManager.addListener(_WindowEventHandler());
  }

  /// 处理关闭事件（最小化到托盘或直接关闭）
  static void _handleClose() async {
    // TODO: 如果启用了系统托盘，则最小化到托盘
    // 否则正常关闭
    await closeApp();
  }

  /// 设置窗口尺寸约束
  static Future<void> setMinimumSize({double? width, double? height}) async {
    final size = await windowManager.getSize();
    await windowManager.setMinimumSize(
      Size(
        width ?? (size.width < minWidth ? minWidth : size.width),
        height ?? (size.height < minHeight ? minHeight : size.height),
      ),
    );
  }

  /// 获取当前窗口大小
  static Future<Size> getWindowSize() => windowManager.getSize();

  /// 设置窗口大小
  static Future<void> setWindowSize(double width, double height) async {
    await windowManager.setSize(Size(width, height));
  }

  /// 最大化/还原窗口
  static Future<bool> toggleMaximize() async {
    final isMaximized = await windowManager.isMaximized();
    if (isMaximized) {
      await windowManager.unmaximize();
      return false;
    } else {
      await windowManager.maximize();
      return true;
    }
  }

  /// 最小化窗口
  static Future<void> minimizeWindow() => windowManager.minimize();

  /// 全屏切换
  static Future<bool> toggleFullScreen() async {
    final isFullScreen = await windowManager.isFullScreen();
    if (isFullScreen) {
      await windowManager.setFullScreen(false);
      return false;
    } else {
      await windowManager.setFullScreen(true);
      return true;
    }
  }

  /// 设置窗口标题
  static Future<void> setTitle(String title) => windowManager.setTitle(title);

  /// 设置窗口不透明度（仅 macOS/Windows）
  static Future<void> setOpacity(double opacity) async {
    if (!kIsWeb && (Platform.isMacOS || Platform.isWindows)) {
      await windowManager.setOpacity(opacity);
    }
  }

  /// 始终置顶
  static Future<void> setAlwaysOnTop(bool onTop) => windowManager.setAlwaysOnTop(onTop);

  /// 保存窗口状态
  static Future<void> _saveWindowState() async {
    try {
      final size = await windowManager.getSize();
      final position = await windowManager.getPosition();
      final isMaximized = await windowManager.isMaximized();

      final state = <String, dynamic>{
        'width': size.width,
        'height': size.height,
        'x': position.dx,
        'y': position.dy,
        'isMaximized': isMaximized,
      };
      // TODO: 保存到 SharedPreferences
    } catch (e) {
      Logger.error('Failed to save window state', error: e);
    }
  }

  /// 恢复窗口状态
  static Future<void> _restoreWindowState() async {
    try {
      // TODO: 从 SharedPreferences 读取保存的状态
      // 这里使用默认值
      await windowManager.setSize(const Size(1200, 800));
      await windowManager.center();
    } catch (e) {
      Logger.warning('Failed to restore window state, using defaults', error: e);
    }
  }

  /// 关闭应用
  static Future<void> closeApp() async {
    await _saveWindowState();
    await windowManager.close();
  }
}

class _WindowEventHandler with WindowListener {
  @override
  void onWindowFocus() {
    Logger.debug('Window focused');
  }

  @override
  void onWindowBlur() {
    Logger.debug('Window blurred');
  }

  @override
  void onWindowClose() {
    WindowManagerService._handleClose();
  }

  @override
  void onWindowResize() {
    WindowManagerService._saveWindowState();
  }

  @override
  void onWindowEvent(String eventName) {}
}
