import 'dart:async';
import 'package:flutter/material.dart';

/// 右键上下文菜单数据项
class ContextMenuItem {
  final IconData? icon;
  final String label;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool isDivider;

  const ContextMenuItem({
    this.icon,
    required this.label,
    this.onPressed,
    this.enabled = true,
    this.isDivider = false,
  });

  factory ContextMenuItem.divider() => const ContextMenuItem(label: '', isDivider: true);
}

void showContextMenu(
  BuildContext context, {
  required Offset position,
  required List<ContextMenuItem> items,
}) {
  final menuItems = <PopupMenuEntry<String>>[];
  for (final item in items) {
    if (item.isDivider) {
      menuItems.add(const PopupMenuDivider());
      continue;
    }
    menuItems.add(
      PopupMenuItem<String>(
        value: item.label,
        enabled: item.enabled,
        child: Row(
          children: [
            if (item.icon != null) ...[
              Icon(item.icon!, size: 18),
              const SizedBox(width: 12),
            ],
            Text(item.label),
          ],
        ),
      ),
    );
  }

  showMenu<String>(
    context: context,
    position: RelativeRect.fromLTRB(
      position.dx,
      position.dy,
      MediaQuery.of(context).size.width - position.dx,
      MediaQuery.of(context).size.height - position.dy,
    ),
    items: menuItems,
  ).then((value) {
    if (value != null) {
      final item = items.where((i) => i.label == value).firstOrNull;
      item?.onPressed?.call();
    }
  });
}

class HoverPreviewWidget extends StatefulWidget {
  final Widget child;
  final Widget previewContent;
  final Duration delay;

  const HoverPreviewWidget({
    super.key,
    required this.child,
    required this.previewContent,
    this.delay = const Duration(milliseconds: 500),
  });

  @override
  State<HoverPreviewWidget> createState() => _HoverPreviewWidgetState();
}

class _HoverPreviewWidgetState extends State<HoverPreviewWidget> {
  bool _isHovering = false;
  bool _showPreview = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovering = true);
        _timer = Timer(widget.delay, () {
          if (mounted && _isHovering) {
            setState(() => _showPreview = true);
          }
        });
      },
      onExit: (_) {
        setState(() {
          _isHovering = false;
          _showPreview = false;
        });
        _timer?.cancel();
      },
      child: Stack(
        children: [
          widget.child,
          if (_showPreview)
            Positioned.fill(
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: widget.previewContent,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
