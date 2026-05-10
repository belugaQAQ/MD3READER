import 'package:flutter/material.dart';

class CardGroup extends StatelessWidget {
  final String? title;
  final List<CardGroupItem> items;

  const CardGroup({
    super.key,
    this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(left: 4, top: 8, bottom: 8),
            child: Text(
              title!,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isFirst = index == 0;
          final isLast = index == items.length - 1;

          return Padding(
            padding: EdgeInsets.only(
              bottom: isLast ? 0 : 2,
            ),
            child: _CardGroupListItem(
              item: item,
              isFirst: isFirst,
              isLast: isLast,
            ),
          );
        }),
      ],
    );
  }
}

class CardGroupItem {
  final IconData? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const CardGroupItem({
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });
}

class _CardGroupListItem extends StatelessWidget {
  final CardGroupItem item;
  final bool isFirst;
  final bool isLast;

  const _CardGroupListItem({
    required this.item,
    required this.isFirst,
    required this.isLast,
  });

  BorderRadius _getBorderRadius() {
    const double cornerRadius = 20.0;
    const double innerRadius = 4.0;

    return BorderRadius.vertical(
      top: Radius.circular(isFirst ? cornerRadius : innerRadius),
      bottom: Radius.circular(isLast ? cornerRadius : innerRadius),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colorScheme.surfaceContainerHigh,
      borderRadius: _getBorderRadius(),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: _getBorderRadius(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (item.leading != null) ...[
                Icon(
                  item.leading,
                  size: 24,
                  color: colorScheme.onSurface,
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (item.subtitle != null)
                      Text(
                        item.subtitle!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                  ],
                ),
              ),
              if (item.trailing != null) item.trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
