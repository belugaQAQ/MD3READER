import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// 全局快捷键定义
class AppShortcuts {
  AppShortcuts._();

  /// 新建对话
  static const newChat = SingleActivator(LogicalKeyboardKey.keyN, control: true);

  /// 发送消息
  static const sendMessage = SingleActivator(LogicalKeyboardKey.keyS, control: true);

  /// 打开搜索
  static const search = SingleActivator(LogicalKeyboardKey.keyF, control: true);

  /// 打开设置
  static const openSettings = SingleActivator(LogicalKeyboardKey.comma, control: true);

  /// 关闭当前对话框/面板
  static const escape = SingleActivator(LogicalKeyboardKey.escape);

  /// 切换侧边栏
  static const toggleSidebar = SingleActivator(LogicalKeyboardKey.backslash, control: true);

  /// 切换暗色模式
  static const toggleDarkMode = SingleActivator(LogicalKeyboardKey.keyD, control: true, shift: true);

  /// 全屏切换
  static const toggleFullscreen = SingleActivator(LogicalKeyboardKey.f11);

  /// 放大字体
  static const zoomIn = SingleActivator(LogicalKeyboardKey.equal, control: true);

  /// 缩小字体
  static const zoomOut = SingleActivator(LogicalKeyboardKey.minus, control: true);

  /// 重置缩放
  static const zoomReset = SingleActivator(LogicalKeyboardKey.digit0, control: true);
}

/// 快捷键处理器
class ShortcutHandler {
  final Map<ShortcutActivator, VoidCallback> _shortcuts = {};

  void register(ShortcutActivator shortcut, VoidCallback callback) {
    _shortcuts[shortcut] = callback;
  }

  void unregister(ShortcutActivator shortcut) {
    _shortcuts.remove(shortcut);
  }

  void unregisterAll() {
    _shortcuts.clear();
  }

  bool handleKeyPress(KeyEvent event) {
    if (event is! KeyDownEvent) return false;

    for (final entry in _shortcuts.entries) {
      if (entry.key.accepts(event, ServicesBinding.instance.keyboard)) {
        entry.value.call();
        return true;
      }
    }
    return false;
  }
}
