import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 模拟翻页动画（简化的 3D 旋转效果）
class SimulationAnimation extends PageAnimation {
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
      // 向前翻页：当前页绕左边缘旋转翻出，新页从右侧出现
      return Stack(
        children: [
          // 底层：新页
          incomingPage,
          // 上层：当前页 3D 旋转翻出
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final value = animation.value;
              final angle = -value * 1.5; // 旋转角度
              final scaleFactor = 1.0 - value * 0.3; // 缩放
              return Transform(
                alignment: Alignment.centerLeft,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.002) // 透视效果
                  ..rotateY(angle)
                  ..scaleByDouble(scaleFactor, scaleFactor, 1.0, 1.0),
                child: Opacity(
                  opacity: (1.0 - value).clamp(0.0, 1.0),
                  child: child,
                ),
              );
            },
            child: currentPage,
          ),
        ],
      );
    } else {
      // 向后翻页：新页绕右边缘旋转翻入
      return Stack(
        children: [
          // 底层：当前页
          currentPage,
          // 上层：新页 3D 旋转翻入
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final value = animation.value;
              final angle = (1.0 - value) * 1.5; // 从旋转到正位
              final scaleFactor = 0.7 + value * 0.3; // 从缩放到正常
              return Transform(
                alignment: Alignment.centerRight,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.002)
                  ..rotateY(angle)
                  ..scaleByDouble(scaleFactor, scaleFactor, 1.0, 1.0),
                child: Opacity(
                  opacity: value.clamp(0.0, 1.0),
                  child: child,
                ),
              );
            },
            child: incomingPage,
          ),
        ],
      );
    }
  }
}
