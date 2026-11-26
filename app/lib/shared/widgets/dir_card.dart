import 'package:flutter/material.dart';

import '../../core/theme/tokens.dart';

/// The standard card: 1px border, 10px radius, 16px padding.
class DirCard extends StatelessWidget {
  const DirCard({super.key, required this.child, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: t.card,
        border: Border.all(color: t.border),
        borderRadius: BorderRadius.circular(Radii.card),
      ),
      child: child,
    );
  }
}

class CardHeader extends StatelessWidget {
  const CardHeader({super.key, required this.title, this.leading, this.trailing});

  final String title;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Text(title, style: Theme.of(context).textTheme.titleSmall),
          ]),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// A list row with a hairline on top and 10px between children.
class DirRow extends StatelessWidget {
  const DirRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: t.divider))),
      child: Row(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            children[i],
          ],
        ],
      ),
    );
  }
}

class MutedText extends StatelessWidget {
  const MutedText(this.text, {super.key, this.color, this.align});

  final String text;
  final Color? color;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodySmall!;
    return Text(text, textAlign: align, style: color == null ? base : base.copyWith(color: color));
  }
}

class StatusDot extends StatelessWidget {
  const StatusDot(this.color, {super.key});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
}

class Avatar extends StatelessWidget {
  const Avatar(this.initials, {super.key});

  final String initials;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: t.avatarBg, shape: BoxShape.circle),
      child: Text(
        initials,
        style: Theme.of(context).textTheme.labelSmall!.copyWith(fontSize: 10, color: t.avatarText),
      ),
    );
  }
}

/// Small keyboard hint, e.g. "Ctrl K".
class KeyHint extends StatelessWidget {
  const KeyHint(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        border: Border.all(color: t.keyBorder),
        borderRadius: BorderRadius.circular(Radii.key),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelSmall),
    );
  }
}
