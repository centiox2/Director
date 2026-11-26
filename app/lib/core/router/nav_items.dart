import 'package:flutter/material.dart';

enum NavGroup { overview, operations, insights }

extension NavGroupLabel on NavGroup {
  String get label => switch (this) {
        NavGroup.overview => 'Overview',
        NavGroup.operations => 'Operations',
        NavGroup.insights => 'Insights',
      };
}

class NavItem {
  const NavItem(this.label, this.path, this.icon, this.group, this.action);
  final String label;
  final String path;
  final IconData icon;
  final NavGroup group;

  /// Label of the accent button in the top bar for this page.
  final String action;
}

const navItems = <NavItem>[
  NavItem('Today', '/today', Icons.today_outlined, NavGroup.overview, '+ Add sale'),
  NavItem('Cash', '/cash', Icons.payments_outlined, NavGroup.overview, '+ Add expense'),
  NavItem('Sales', '/sales', Icons.shopping_bag_outlined, NavGroup.overview, '+ Add sale'),
  NavItem('Debtors', '/debtors', Icons.account_balance_wallet_outlined, NavGroup.overview, 'Send reminders'),
  NavItem('Stock', '/stock', Icons.inventory_2_outlined, NavGroup.operations, '+ Add stock'),
  NavItem('Tasks', '/tasks', Icons.check_circle_outline, NavGroup.operations, '+ New task'),
  NavItem('Team', '/team', Icons.group_outlined, NavGroup.operations, '+ Invite staff'),
  NavItem('Reports', '/reports', Icons.bar_chart_outlined, NavGroup.insights, '+ New report'),
  NavItem('Daily summary', '/summary', Icons.chat_bubble_outline, NavGroup.insights, 'Send test'),
];
