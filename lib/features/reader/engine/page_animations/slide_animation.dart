import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 水平滑动翻页动画
class SlideAnimation extends PageAnimation {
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
    final outgoingPage = currentPage;

    if (incomingPage == null) {
      return currentPage;
    }

    return Stack(
      children: [
        // 出场页
        SlideTransition(
          position: Tween<Offset>(
            begin: Offset.zero,
            end: isForward ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0),
          ).animate(animation),
          child: outgoingPage,
        ),
        // 入场页
        SlideTransition(
          position: Tween<Offset>(
            begin: isForward ? const Offset(1.0, 0.0) : const Offset(-1.0, 0.0),
            end: Offset.zero,
          ).animate(animation),
          child: incomingPage,
        ),
      ],
    );
  }
}
