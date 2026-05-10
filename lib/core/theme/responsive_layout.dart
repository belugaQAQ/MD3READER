import 'package:flutter/material.dart';

class ResponsiveLayout {
  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < 600;
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= 600 && w < 1200;
  }
  static bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width >= 1200;

  static int bookGridColumns(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 600) return 3;
    if (w < 900) return 4;
    if (w < 1200) return 5;
    return 6;
  }
}
