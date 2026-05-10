import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 淡入淡出翻页动画
class FadeAnimation extends PageAnimation {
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

    return Stack(
      children: [
        // 出场页淡出
        FadeTransition(
          opacity: Tween<double>(begin: 1.0, end: 0.0).animate(animation),
          child: currentPage,
        ),
        // 入场页淡入
        FadeTransition(
          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(animation),
          child: incomingPage,
        ),
      ],
    );
  }
}
