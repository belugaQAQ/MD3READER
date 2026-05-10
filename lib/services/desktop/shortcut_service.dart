import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/logger.dart';
import 'window_service.dart';
import 'dart:io' show Platform;

/// 快捷键服务
class ShortcutService {
  final Ref _ref;
  bool _isRegistered = false;

  ShortcutService(this._ref);

  /// 注册全局快捷键
  void register() {
    if (_isRegistered) return;
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;

    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
    _isRegistered = true;
    AppLogger.info('快捷键服务已注册', 'ShortcutService');
  }

  /// 注销全局快捷键
  void unregister() {
    if (!_isRegistered) return;
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    _isRegistered = false;
    AppLogger.info('快捷键服务已注销', 'ShortcutService');
  }

  /// 处理键盘事件
  bool _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return false;

    final isCtrl = HardwareKeyboard.instance.isControlPressed;
    final isAlt = HardwareKeyboard.instance.isAltPressed;

    // Ctrl+O -> 导航到书库
    if (isCtrl && !isAlt && event.logicalKey == LogicalKeyboardKey.keyO) {
      _navigateTo('/library');
      return true;
    }

    // Ctrl+F -> 导航到搜索
    if (isCtrl && !isAlt && event.logicalKey == LogicalKeyboardKey.keyF) {
      _navigateTo('/search');
      return true;
    }

    // Ctrl+, -> 导航到设置
    if (isCtrl && !isAlt && event.logicalKey == LogicalKeyboardKey.comma) {
      _navigateTo('/settings');
      return true;
    }

    // F11 -> 切换全屏
    if (event.logicalKey == LogicalKeyboardKey.f11) {
      _toggleFullScreen();
      return true;
    }

    // Escape -> 返回
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _goBack();
      return true;
    }

    return false;
  }

  void _navigateTo(String path) {
    try {
      final router = _ref.read(appRouterProvider);
      final navigatorKey = router.configuration.navigatorKey;
      final context = navigatorKey.currentContext;
      if (context != null) {
        context.go(path);
      }
    } catch (e) {
      AppLogger.error('快捷键导航失败', 'ShortcutService', e);
    }
  }

  void _toggleFullScreen() {
    try {
      final windowService = _ref.read(windowServiceProvider);
      windowService.toggleFullScreen();
    } catch (e) {
      AppLogger.error('快捷键切换全屏失败', 'ShortcutService', e);
    }
  }

  void _goBack() {
    try {
      final router = _ref.read(appRouterProvider);
      final navigatorKey = router.configuration.navigatorKey;
      final context = navigatorKey.currentContext;
      if (context != null && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    } catch (e) {
      AppLogger.error('快捷键返回失败', 'ShortcutService', e);
    }
  }
}

/// 窗口服务 Provider
final windowServiceProvider = Provider<WindowService>((ref) {
  return WindowService();
});

/// 快捷键服务 Provider
final shortcutServiceProvider = Provider<ShortcutService>((ref) {
  return ShortcutService(ref);
});
