import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';
import 'dart:io' show Platform;
import '../../../core/constants/storage_constants.dart';
import '../../../core/utils/logger.dart';

class WindowService with WindowListener {
  static const _defaultSize = Size(1200, 800);
  static const _minSize = Size(800, 600);
  static const _title = '阅读器';

  SharedPreferences? _prefs;

  /// 初始化窗口
  Future<void> initialize() async {
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;

    await windowManager.ensureInitialized();

    const windowOptions = WindowOptions(
      size: _defaultSize,
      minimumSize: _minSize,
      center: true,
      title: _title,
    );

    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await restoreBounds();
      await windowManager.show();
    });

    windowManager.addListener(this);
  }

  /// 设置 SharedPreferences 引用
  void setPreferences(SharedPreferences prefs) {
    _prefs = prefs;
  }

  /// 保存窗口位置和大小
  Future<void> saveBounds() async {
    if (_prefs == null) return;
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;

    try {
      final size = await windowManager.getSize();
      final position = await windowManager.getPosition();
      final isMaximized = await windowManager.isMaximized();
      final isFullScreen = await windowManager.isFullScreen();

      final bounds = jsonEncode({
        'x': position.dx,
        'y': position.dy,
        'width': size.width,
        'height': size.height,
        'isMaximized': isMaximized,
        'isFullScreen': isFullScreen,
      });

      await _prefs!.setString(StorageConstants.windowBounds, bounds);
    } catch (e) {
      AppLogger.error('保存窗口位置失败', 'WindowService', e);
    }
  }

  /// 恢复窗口位置和大小
  Future<void> restoreBounds() async {
    if (_prefs == null) return;
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;

    try {
      final boundsStr = _prefs!.getString(StorageConstants.windowBounds);
      if (boundsStr == null) return;

      final bounds = jsonDecode(boundsStr) as Map<String, dynamic>;
      final x = (bounds['x'] as num).toDouble();
      final y = (bounds['y'] as num).toDouble();
      final width = (bounds['width'] as num).toDouble();
      final height = (bounds['height'] as num).toDouble();
      final isMaximized = bounds['isMaximized'] as bool? ?? false;
      final isFullScreen = bounds['isFullScreen'] as bool? ?? false;

      await windowManager.setSize(Size(width, height));
      await windowManager.setPosition(Offset(x, y));

      if (isFullScreen) {
        await windowManager.setFullScreen(true);
      } else if (isMaximized) {
        await windowManager.maximize();
      }
    } catch (e) {
      AppLogger.error('恢复窗口位置失败', 'WindowService', e);
    }
  }

  /// 切换全屏模式
  Future<void> toggleFullScreen() async {
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;

    try {
      final isFullScreen = await windowManager.isFullScreen();
      await windowManager.setFullScreen(!isFullScreen);
    } catch (e) {
      AppLogger.error('切换全屏失败', 'WindowService', e);
    }
  }

  /// WindowListener 回调
  @override
  void onWindowClose() async {
    await saveBounds();
    await windowManager.destroy();
  }

  @override
  void onWindowMaximize() {}

  @override
  void onWindowUnmaximize() {}

  @override
  void onWindowMinimize() {}

  @override
  void onWindowRestore() {}

  @override
  void onWindowResize() {}

  @override
  void onWindowMove() {}

  @override
  void onWindowEnterFullScreen() {}

  @override
  void onWindowLeaveFullScreen() {}

  @override
  void onWindowEvent(String eventName) {}
}
