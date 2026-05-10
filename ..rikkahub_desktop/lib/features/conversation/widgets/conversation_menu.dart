import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum ConversationMenuAction {
  open,
  editTitle,
  pin,
  unpin,
  export,
  delete,
}

class ConversationMenu {
  static Future<ConversationMenuAction?> show({
    required BuildContext context,
    required Offset position,
    required bool isPinned,
    required bool hasMessages,
  }) async {
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final screenSize = MediaQuery.of(context).size;

    final items = <PopupMenuEntry<ConversationMenuAction>>[
      PopupMenuItem<ConversationMenuAction>(
        value: ConversationMenuAction.open,
        height: 40,
        child: const Row(
          children: [
            Icon(Icons.chat_outlined, size: 18),
            SizedBox(width: 12),
            Text('Open'),
          ],
        ),
      ),
      const PopupMenuDivider(height: 1),
      PopupMenuItem<ConversationMenuAction>(
        value: ConversationMenuAction.editTitle,
        height: 40,
        child: const Row(
          children: [
            Icon(Icons.edit_outlined, size: 18),
            SizedBox(width: 12),
            Text('Edit Title'),
          ],
        ),
      ),
      PopupMenuItem<ConversationMenuAction>(
        value: isPinned
            ? ConversationMenuAction.unpin
            : ConversationMenuAction.pin,
        height: 40,
        child: Row(
          children: [
            Icon(
              isPinned ? Icons.push_pin_outlined : Icons.push_pin,
              size: 18,
            ),
            const SizedBox(width: 12),
            Text(isPinned ? 'Unpin' : 'Pin to Top'),
          ],
        ),
      ),
      if (hasMessages) ...[
        const PopupMenuDivider(height: 1),
        PopupMenuItem<ConversationMenuAction>(
          value: ConversationMenuAction.export,
          height: 40,
          child: const Row(
            children: [
              Icon(Icons.file_download_outlined, size: 18),
              SizedBox(width: 12),
              Text('Export...'),
            ],
          ),
        ),
      ],
      const PopupMenuDivider(height: 1),
      PopupMenuItem<ConversationMenuAction>(
        value: ConversationMenuAction.delete,
        height: 40,
        child: Row(
          children: [
            Icon(
              Icons.delete_outline,
              size: 18,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(width: 12),
            Text(
              'Delete',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ),
      ),
    ];

    final result = await showMenu<ConversationMenuAction>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx.clamp(0, screenSize.width - 200),
        position.dy.clamp(0, screenSize.height - 300),
        position.dx + 200 > screenSize.width
            ? 0
            : screenSize.width - position.dx - 200,
        position.dy + 300 > screenSize.height
            ? 0
            : screenSize.height - position.dy - 300,
      ),
      items: items,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 8,
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
    );

    return result;
  }

  static Future<bool> confirmDelete(BuildContext context, String title) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Conversation'),
        content: Text('Are you sure you want to delete "$title"?\n\nThis action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    ).then((v) => v ?? false);
  }
}
