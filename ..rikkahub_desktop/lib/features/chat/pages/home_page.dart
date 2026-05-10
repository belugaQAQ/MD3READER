import 'package:flutter/material.dart';
import '../widgets/chat_sidebar.dart';
import '../widgets/chat_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _selectedConversationId;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final sidebarWidth = (screenWidth * 0.2).clamp(280.0, 320.0);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Row(
        children: [
          Container(
            width: sidebarWidth,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: ChatSidebar(
                selectedConversationId: _selectedConversationId,
                onConversationSelected: (id) {
                  setState(() {
                    _selectedConversationId = id;
                  });
                },
                onNewChat: () {
                  setState(() {
                    _selectedConversationId = null;
                  });
                },
              ),
            ),
          ),
          Expanded(
            child: ChatContent(
              conversationId: _selectedConversationId,
            ),
          ),
        ],
      ),
    );
  }
}
