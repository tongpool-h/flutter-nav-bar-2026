import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Style 2 · Center action button
///
/// A white bar with rounded top corners and a notch for a raised,
/// centre-docked action button. Four tabs: two left, two right.
/// The selected tab turns teal and shows a small coral dot.
///
/// Use it together with [CenterActionButton]:
/// ```dart
/// Scaffold(
///   bottomNavigationBar: CenterActionNav(...),
///   floatingActionButton: CenterActionButton(onPressed: ...),
///   floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
/// )
/// ```
class CenterActionNav extends StatelessWidget {
  const CenterActionNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.accent = AppColors.coral,
  }); // expects exactly 4 tabs (2 left, 2 right)

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    Widget tab(int i) => Expanded(
          child: _CenterTab(
            item: items[i],
            selected: i == currentIndex,
            accent: accent,
            onTap: () => onTap(i),
          ),
        );

    return BottomAppBar(
      height: 84,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 12,
      shadowColor: AppColors.ink.withValues(alpha: 0.25),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      notchMargin: 6,
      clipBehavior: Clip.antiAlias,
      // Rounded top corners + a circular notch around the FAB.
      shape: const AutomaticNotchedShape(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        CircleBorder(),
      ),
      child: Row(
        children: [
          tab(0),
          tab(1),
          const SizedBox(width: 76), // space under the centre button
          tab(2),
          tab(3),
        ],
      ),
    );
  }
}

/// The raised round button that sits in the notch.
class CenterActionButton extends StatelessWidget {
  const CenterActionButton({
    super.key,
    required this.onPressed,
    this.icon = Icons.add_rounded,
    this.tooltip = 'Book a trip',
    this.color = AppColors.coral,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final String tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      backgroundColor: color,
      foregroundColor: Colors.white,
      elevation: 6,
      shape: const CircleBorder(),
      child: Icon(icon, size: 30),
    );
  }
}

class _CenterTab extends StatelessWidget {
  const _CenterTab({
    required this.item,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  static const _duration = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.teal : AppColors.muted;

    return Semantics(
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: onTap,
        radius: 32,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(selected ? item.activeIcon : item.icon, color: color, size: 24),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: _duration,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
              child: Text(item.label),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: _duration,
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: selected ? accent : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
