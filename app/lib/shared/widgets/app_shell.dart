import 'package:flutter/material.dart';

import '../../core/router/nav_items.dart';
import 'sidebar.dart';
import 'top_bar.dart';

/// Desktop shell: sidebar + top bar + page. The narrow ("pocket") layout for
/// Android is added later, reusing the same screens and tokens.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  NavItem get _current =>
      navItems.firstWhere((n) => location.startsWith(n.path), orElse: () => navItems.first);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(current: _current),
          Expanded(
            child: Column(
              children: [
                TopBar(item: _current),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
