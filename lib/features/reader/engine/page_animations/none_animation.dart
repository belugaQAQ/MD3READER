import 'package:flutter/material.dart';
import 'page_animation.dart';

/// 无动画翻页（直接切换）
class NoneAnimation extends PageAnimation {
  @override
  Widget build(
    BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  }) {
    // 无动画，直接显示当前页
    return currentPage;
  }
}
