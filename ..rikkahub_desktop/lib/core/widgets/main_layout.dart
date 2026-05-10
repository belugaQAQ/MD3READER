import 'package:flutter/material.dart';

class HomeLayout extends StatelessWidget {
  final Widget sidebar;
  final Widget content;
  
  const HomeLayout({
    super.key,
    required this.sidebar,
    required this.content,
  });
  
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final sidebarWidth = screenWidth * 0.2 > 320 ? 320.0 : (screenWidth * 0.2 < 280 ? 280.0 : screenWidth * 0.2);
    
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: sidebarWidth,
            child: sidebar,
          ),
          Container(
            width: 1,
            color: Theme.of(context).dividerColor,
          ),
          Expanded(
            child: content,
          ),
        ],
      ),
    );
  }
}
