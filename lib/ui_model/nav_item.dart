import 'package:flutter/material.dart';

class NavItem {
  final String title;
  Widget? icon;
  Widget? activeIcon;
  final Widget page;

  NavItem({
    required this.title,
    this.icon,
    required this.page,
    this.activeIcon,
  });
}
