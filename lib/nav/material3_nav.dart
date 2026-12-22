import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Style 4 · Material 3 indicator
///
/// Flutter's built-in [NavigationBar] styled with Voyara colours:
/// a pill indicator behind the selected icon and a label under every tab.
/// The easiest style to read, and the least code.
class Material3Nav extends StatelessWidget {
  const Material3Nav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.indicator = const Color(0xFFBFDDE2),
  });

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color indicator;

  @override
  Widget build(BuildContext context) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            color: selected ? const Color(0xFF0F2E36) : const Color(0xFF4A5660),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? AppColors.teal : const Color(0xFF4A5660),
          );
        }),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        height: 80,
        backgroundColor: const Color(0xFFE9F0F0),
        surfaceTintColor: Colors.transparent,
        indicatorColor: indicator,
        indicatorShape: const StadiumBorder(),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        animationDuration: const Duration(milliseconds: 400),
        destinations: [
          for (final item in items)
            NavigationDestination(
              icon: Icon(item.icon),
              selectedIcon: Icon(item.activeIcon),
              label: item.label,
            ),
        ],
      ),
    );
  }
}
