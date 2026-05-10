import 'package:flutter/material.dart';

class Breakpoints {
  Breakpoints._();
  static const double mobile = 600;
  static const double tablet = 1200;
  static const double desktop = 1600;
}

enum LayoutType {
  mobile,
  tablet,
  desktop,
}

class ResponsiveLayout {
  ResponsiveLayout._();

  static LayoutType getLayoutType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < Breakpoints.mobile) {
      return LayoutType.mobile;
    } else if (width < Breakpoints.tablet) {
      return LayoutType.tablet;
    } else {
      return LayoutType.desktop;
    }
  }

  static bool isMobile(BuildContext context) =>
      getLayoutType(context) == LayoutType.mobile;

  static bool isTablet(BuildContext context) =>
      getLayoutType(context) == LayoutType.tablet;

  static bool isDesktop(BuildContext context) =>
      getLayoutType(context) == LayoutType.desktop;

  static double getSidebarWidth(BuildContext context) {
    switch (getLayoutType(context)) {
      case LayoutType.mobile:
        return 0;
      case LayoutType.tablet:
        return 256;
      case LayoutType.desktop:
        return 280;
    }
  }

  static double getContentMaxWidth(BuildContext context) {
    switch (getLayoutType(context)) {
      case LayoutType.mobile:
        return double.infinity;
      case LayoutType.tablet:
        return 800;
      case LayoutType.desktop:
        return 1000;
    }
  }
}

class AdaptiveScaffold extends StatelessWidget {
  final Widget body;
  final Widget? navigationRail;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final PreferredSizeWidget? appBar;
  final FloatingActionButton? floatingActionButton;

  const AdaptiveScaffold({
    super.key,
    required this.body,
    this.navigationRail,
    this.bottomNavigationBar,
    this.drawer,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    final layoutType = ResponsiveLayout.getLayoutType(context);

    switch (layoutType) {
      case LayoutType.mobile:
        return Scaffold(
          appBar: appBar,
          body: body,
          drawer: drawer,
          bottomNavigationBar: bottomNavigationBar,
          floatingActionButton: floatingActionButton,
        );

      case LayoutType.tablet:
        return Scaffold(
          appBar: appBar,
          body: Row(
            children: [
              if (navigationRail != null) navigationRail!,
              Expanded(child: body),
            ],
          ),
          floatingActionButton: floatingActionButton,
        );

      case LayoutType.desktop:
        return Scaffold(
          body: Row(
            children: [
              if (navigationRail != null)
                SizedBox(
                  width: ResponsiveLayout.getSidebarWidth(context),
                  child: navigationRail!,
                ),
              Expanded(
                child: Column(
                  children: [
                    if (appBar != null) Flexible(child: appBar!),
                    Expanded(child: body),
                  ],
                ),
              ),
            ],
          ),
          floatingActionButton: floatingActionButton,
        );
    }
  }
}
