import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 滚动模式（无翻页动画，直接显示内容）
class ScrollAnimation extends PageAnimation {
  @override
  Widget build(
    BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    // 滚动模式下不使用翻页动画，直接显示当前页
    return currentPage;
  }
}
