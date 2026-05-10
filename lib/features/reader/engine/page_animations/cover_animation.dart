import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 覆盖翻页动画（新页从右侧滑入覆盖旧页）
class CoverAnimation extends PageAnimation {
  @override
  Widget build(
    BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    final animation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    final incomingPage = isForward ? nextPage : previousPage;

    if (incomingPage == null) {
      return currentPage;
    }

    if (isForward) {
      // 向前翻页：新页从右侧滑入覆盖
      return Stack(
        children: [
          // 底层：当前页（不动）
          currentPage,
          // 上层：新页滑入
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: incomingPage,
          ),
        ],
      );
    } else {
      // 向后翻页：当前页向右滑出，露出上一页
      return Stack(
        children: [
          // 底层：上一页
          incomingPage,
          // 上层：当前页滑出
          SlideTransition(
            position: Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(1.0, 0.0),
            ).animate(animation),
            child: currentPage,
          ),
        ],
      );
    }
  }
}
