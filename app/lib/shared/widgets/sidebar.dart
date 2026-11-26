import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/nav_items.dart';
import '../../core/theme/tokens.dart';
import 'dir_card.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key, required this.current});

  final NavItem current;

  // TODO(slice 1b): read business and user from the session once auth exists.
  static const _businessName = 'Kamau Agrovet';

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return Container(
      width: Space.sidebarWidth,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.sidebar,
        border: Border(right: BorderSide(color: t.sidebarBorder)),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 16),
                    child: Row(children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: t.accent,
                          borderRadius: BorderRadius.circular(Radii.chip),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Text(_businessName, style: text.titleSmall),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      border: Border.all(color: t.searchBorder),
                      borderRadius: BorderRadius.circular(Radii.button),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Search or add', style: text.bodyMedium!.copyWith(color: t.muted)),
                        const KeyHint('Ctrl K'),
                      ],
                    ),
                  ),
                  for (final group in NavGroup.values) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 14, 10, 6),
                      child: Text(
                        group.label.toUpperCase(),
                        style: text.labelSmall!.copyWith(color: t.mutedDim, letterSpacing: 0.66),
                      ),
                    ),
                    for (final item in navItems.where((n) => n.group == group))
                      _NavTile(item: item, active: item.path == current.path),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(children: [
              const Avatar('JK'),
              const SizedBox(width: 9),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('James Kamau', style: text.bodyMedium),
                  Text('Owner', style: text.bodySmall),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.item, required this.active});

  final NavItem item;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final color = active ? t.textStrong : t.navText;
    final radius = BorderRadius.circular(Radii.chip);
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Material(
        color: active ? t.navActive : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          hoverColor: t.navActive,
          onTap: () => context.go(item.path),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Row(children: [
              Icon(item.icon, size: 15, color: color),
              const SizedBox(width: 9),
              Text(item.label, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: color)),
            ]),
          ),
        ),
      ),
    );
  }
}
