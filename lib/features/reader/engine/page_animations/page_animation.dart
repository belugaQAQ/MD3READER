import 'package:flutter/material.dart';

/// 翻页动画抽象基类
abstract class PageAnimation {
  /// 构建翻页动画
  ///
  /// [currentPage] - 当前页内容
  /// [previousPage] - 上一页内容（可能为 null）
  /// [nextPage] - 下一页内容（可能为 null）
  /// [controller] - 动画控制器
  /// [isForward] - true 表示向前翻页（下一页），false 表示向后翻页（上一页）
  Widget build(
    BuildContext context, {
    required Widget currentPage,
    required Widget? previousPage,
    required Widget? nextPage,
    required AnimationController controller,
    required bool isForward,
  });
}
