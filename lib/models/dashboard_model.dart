import 'package:flutter/material.dart';

class DashboardStat {
  final String title;
  final String value;
  final String changePercentage;
  final String changeDescription;
  final bool isPositive;
  final IconData icon;
  final Color iconBackgroundColor;

  DashboardStat({
    required this.title,
    required this.value,
    required this.changePercentage,
    required this.changeDescription,
    required this.isPositive,
    required this.icon,
    required this.iconBackgroundColor,
  });
}

class MenuItem {
  final String title;
  final IconData icon;
  final String route;
  final bool hasSubmenu;

  const MenuItem({
    required this.title,
    required this.icon,
    required this.route,
    this.hasSubmenu = false,
  });
}
