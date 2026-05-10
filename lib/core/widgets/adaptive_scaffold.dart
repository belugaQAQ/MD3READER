import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget child;
  const AdaptiveScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final colorScheme = Theme.of(context).colorScheme;

    const destinations = [
      NavigationDestination(icon: Icon(Icons.auto_stories), label: '书架', selectedIcon: Icon(Icons.auto_stories)),
      NavigationDestination(icon: Icon(Icons.folder_outlined), label: '书库', selectedIcon: Icon(Icons.folder)),
      NavigationDestination(icon: Icon(Icons.search), label: '搜索', selectedIcon: Icon(Icons.search)),
      NavigationDestination(icon: Icon(Icons.settings_outlined), label: '设置', selectedIcon: Icon(Icons.settings)),
    ];

    final currentLocation = GoRouterState.of(context).uri.path;
    int selectedIndex = 0;
    if (currentLocation.startsWith('/library')) {
      selectedIndex = 1;
    } else if (currentLocation.startsWith('/search')) {
      selectedIndex = 2;
    } else if (currentLocation.startsWith('/settings')) {
      selectedIndex = 3;
    }

    void onDestinationSelected(int index) {
      switch (index) {
        case 0: context.go('/bookshelf');
        case 1: context.go('/library');
        case 2: context.go('/search');
        case 3: context.go('/settings');
      }
    }

    if (width < 600) {
      return Scaffold(
        body: child,
        bottomNavigationBar: NavigationBar(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            destinations: destinations.map((d) => NavigationRailDestination(
              icon: d.icon,
              selectedIcon: d.selectedIcon,
              label: Text(d.label),
            )).toList(),
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            labelType: NavigationRailLabelType.all,
            backgroundColor: colorScheme.surfaceContainerLow,
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
