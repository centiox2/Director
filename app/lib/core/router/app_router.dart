import 'package:go_router/go_router.dart';

import '../../features/placeholder/placeholder_screen.dart';
import '../../features/today/today_screen.dart';
import '../../shared/widgets/app_shell.dart';
import 'nav_items.dart';

GoRouter createRouter() => GoRouter(
      initialLocation: '/today',
      routes: [
        ShellRoute(
          builder: (context, state, child) => AppShell(location: state.uri.path, child: child),
          routes: [
            for (final item in navItems)
              GoRoute(
                path: item.path,
                pageBuilder: (context, state) => NoTransitionPage(
                  child: item.path == '/today'
                      ? const TodayScreen()
                      : PlaceholderScreen(title: item.label),
                ),
              ),
          ],
        ),
      ],
    );
