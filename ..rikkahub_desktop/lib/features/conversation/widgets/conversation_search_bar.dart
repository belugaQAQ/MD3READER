import 'package:flutter/material.dart';
import '../providers/conversation_provider.dart';

class ConversationSearchBar extends StatefulWidget {
  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback? onClear;
  final bool showSortOptions;
  final ValueChanged<ConversationSortOrder>? onSortChanged;
  final ConversationSortOrder currentSortOrder;

  const ConversationSearchBar({
    super.key,
    required this.query,
    required this.onQueryChanged,
    this.onClear,
    this.showSortOptions = true,
    this.onSortChanged,
    required this.currentSortOrder,
  });

  @override
  State<ConversationSearchBar> createState() => _ConversationSearchBarState();
}

class _ConversationSearchBarState extends State<ConversationSearchBar> {
  late TextEditingController _controller;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.query);
  }

  @override
  void didUpdateWidget(ConversationSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query && _controller.text != widget.query) {
      _controller.text = widget.query;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(_isFocused ? 12 : 24),
                  border: Border.all(
                    color: _isFocused
                        ? colorScheme.primary.withOpacity(0.5)
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: FocusScope(
                  onFocusChange: (hasFocus) =>
                      setState(() => _isFocused = hasFocus),
                  child: TextField(
                    controller: _controller,
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'Search conversations...',
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                      prefixIcon: Icon(
                        Icons.search,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      suffixIcon: widget.query.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear,
                                size: 18,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              onPressed: () {
                                _controller.clear();
                                widget.onQueryChanged('');
                                widget.onClear?.call();
                              },
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                    onChanged: widget.onQueryChanged,
                    textInputAction: TextInputAction.search,
                  ),
                ),
              ),
            ),
            if (widget.showSortOptions) ...[
              const SizedBox(width: 8),
              _buildSortButton(colorScheme),
            ],
          ],
        ),
        if (widget.showSortOptions && widget.query.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4),
            child: Text(
              '${widget.query.length > 0 ? "Searching for \"${widget.query}\"" : ""}',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
      ],
    );
  }

  Widget _buildSortButton(ColorScheme colorScheme) {
    return PopupMenuButton<ConversationSortOrder>(
      icon: Icon(
        Icons.sort,
        size: 20,
        color: colorScheme.onSurfaceVariant,
      ),
      tooltip: 'Sort by',
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      position: PopupMenuPosition.under,
      initialValue: widget.currentSortOrder,
      onSelected: (order) => widget.onSortChanged?.call(order),
      itemBuilder: (context) => [
        _buildSortMenuItem(
          context,
          ConversationSortOrder.updatedAt,
          Icons.access_time,
          'Recently Updated',
        ),
        _buildSortMenuItem(
          context,
          ConversationSortOrder.createdAt,
          Icons.calendar_today,
          'Recently Created',
        ),
        _buildSortMenuItem(
          context,
          ConversationSortOrder.title,
          Icons.sort_by_alpha,
          'Title (A-Z)',
        ),
      ],
    );
  }

  PopupMenuEntry<ConversationSortOrder> _buildSortMenuItem(
    BuildContext context,
    ConversationSortOrder order,
    IconData icon,
    String label,
  ) {
    final isSelected = widget.currentSortOrder == order;
    final theme = Theme.of(context);

    return PopupMenuItem<ConversationSortOrder>(
      value: order,
      height: 40,
      child: Row(
        children: [
          Icon(icon, size: 18, color: isSelected ? theme.colorScheme.primary : null),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? theme.colorScheme.primary : null,
              ),
            ),
          ),
          if (isSelected)
            Icon(Icons.check, size: 18, color: theme.colorScheme.primary),
        ],
      ),
    );
  }
}
