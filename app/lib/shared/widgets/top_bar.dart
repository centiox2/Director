import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/router/nav_items.dart';
import '../../core/state/branch_filter.dart';
import '../../core/theme/tokens.dart';
import '../../core/util/dates.dart';

class TopBar extends ConsumerWidget {
  const TopBar({super.key, required this.item});

  final NavItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final selected = ref.watch(branchFilterProvider);
    return Container(
      height: Space.topBarHeight,
      padding: const EdgeInsets.symmetric(horizontal: Space.xl),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: t.sidebarBorder))),
      child: Row(
        children: [
          Text(item.label, style: text.titleMedium),
          const SizedBox(width: 20),
          for (final branch in branchOptions)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _BranchChip(
                label: branch,
                active: branch == selected,
                onTap: () => ref.read(branchFilterProvider.notifier).state = branch,
              ),
            ),
          const Spacer(),
          Text(topBarDate(DateTime.now()), style: text.bodySmall),
          const SizedBox(width: 10),
          Material(
            color: t.accent,
            borderRadius: BorderRadius.circular(Radii.button),
            child: InkWell(
              borderRadius: BorderRadius.circular(Radii.button),
              onTap: () {}, // quick-add forms arrive in slice 2
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                child: Text(
                  item.action,
                  style: text.bodyMedium!.copyWith(color: t.onAccent, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchChip extends StatelessWidget {
  const _BranchChip({required this.label, required this.active, required this.onTap});

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Radii.chip),
      side: BorderSide(color: t.chipBorder),
    );
    return Material(
      color: active ? t.navActive : Colors.transparent,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: active ? t.textStrong : t.navText,
                ),
          ),
        ),
      ),
    );
  }
}
