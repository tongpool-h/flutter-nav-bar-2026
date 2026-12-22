import 'package:flutter/material.dart';

/// Voyara colour tokens used by every navigation bar style.
class AppColors {
  AppColors._();

  static const teal = Color(0xFF0F4C5C); // primary (lagoon teal)
  static const coral = Color(0xFFFF7A59); // accent (sunset coral)
  static const sand = Color(0xFFF7F4EF); // background
  static const ink = Color(0xFF14212B); // text
  static const muted = Color(0xFF66727D); // secondary text
}

/// One tab of the bottom navigation bar.
class NavItem {
  const NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// The five Voyara tabs (Home · Explore · Trips · Saved · Profile).
const List<NavItem> voyaraTabs = [
  NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home'),
  NavItem(icon: Icons.explore_outlined, activeIcon: Icons.explore, label: 'Explore'),
  NavItem(icon: Icons.work_outline_rounded, activeIcon: Icons.work_rounded, label: 'Trips'),
  NavItem(icon: Icons.favorite_border_rounded, activeIcon: Icons.favorite_rounded, label: 'Saved'),
  NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Profile'),
];
