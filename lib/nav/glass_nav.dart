import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Style 3 · Frosted glass
///
/// A translucent floating bar that blurs whatever scrolls behind it.
/// A round highlight slides to the selected tab. Icons only (each has a
/// tooltip / semantics label).
///
/// Use with `Scaffold(extendBody: true, bottomNavigationBar: GlassNav(...))`
/// — without `extendBody` there is nothing behind the bar to blur.
class GlassNav extends StatelessWidget {
  const GlassNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.highlight = AppColors.ink,
  });

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color highlight;

  static const double _barHeight = 68;
  static const double _bubble = 52;
  static const double _radius = 26;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        // Shadow sits outside the clip so it is not cut off.
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            boxShadow: [
              BoxShadow(
                color: AppColors.ink.withValues(alpha: 0.22),
                blurRadius: 40,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_radius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: _barHeight,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(_radius),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.85)),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final slot = constraints.maxWidth / items.length;
                    return Stack(
                      children: [
                        // Sliding highlight behind the selected icon.
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOutCubic,
                          left: currentIndex * slot + (slot - _bubble) / 2,
                          top: (constraints.maxHeight - _bubble) / 2,
                          width: _bubble,
                          height: _bubble,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: highlight,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            for (var i = 0; i < items.length; i++)
                              Expanded(
                                child: _GlassTab(
                                  item: items[i],
                                  selected: i == currentIndex,
                                  onTap: () => onTap(i),
                                ),
                              ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassTab extends StatelessWidget {
  const _GlassTab({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: item.label,
      child: Semantics(
        button: true,
        selected: selected,
        label: item.label,
        excludeSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: 28,
          child: Center(
            child: TweenAnimationBuilder<Color?>(
              duration: const Duration(milliseconds: 300),
              tween: ColorTween(
                end: selected ? Colors.white : const Color(0xFF22313C),
              ),
              builder: (context, color, _) => Icon(
                selected ? item.activeIcon : item.icon,
                size: 23,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
