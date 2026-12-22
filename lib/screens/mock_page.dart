import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Simple placeholder page shown above each navigation bar.
///
/// The bottom padding comes from `MediaQuery.paddingOf(context).bottom`,
/// so when the Scaffold uses `extendBody: true` the last items can still
/// scroll clear of a floating bar.
class MockPage extends StatelessWidget {
  const MockPage({
    super.key,
    required this.title,
    this.colorfulGrid = false,
    this.onBack,
  });

  final String title;

  /// Bright tiles all the way down, so the glass bar has something to blur.
  final bool colorfulGrid;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);

    return ListView(
      padding: EdgeInsets.fromLTRB(24, insets.top + 24, 24, insets.bottom + 24),
      children: [
        Row(
          children: [
            if (onBack != null) ...[
              IconButton(
                onPressed: onBack,
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back_rounded, color: AppColors.ink),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Voyara',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                      letterSpacing: -0.6,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(radius: 22, backgroundColor: Color(0xFFE6E1D8)),
          ],
        ),
        const SizedBox(height: 20),
        if (colorfulGrid)
          const _TileGrid()
        else ...[
          const _HeroCard(),
          const SizedBox(height: 20),
          for (var i = 0; i < 6; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _SkeletonRow(index: i),
            ),
        ],
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.teal,
        borderRadius: BorderRadius.circular(26),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Featured',
            style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Text(
            'Your next trip',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    Widget bar(double widthFactor, double height, Color color) => FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: widthFactor,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        );

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: index.isEven ? const Color(0xFFF6D2C6) : const Color(0xFFCFE2E6),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                bar(0.7 - (index % 3) * 0.06, 12, const Color(0xFFE3DED5)),
                const SizedBox(height: 8),
                bar(0.45 - (index % 3) * 0.04, 10, const Color(0xFFEEEAE3)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TileGrid extends StatelessWidget {
  const _TileGrid();

  static const _tiles = [
    ('Islands', AppColors.teal, Colors.white),
    ('Deserts', AppColors.coral, AppColors.ink),
    ('Old towns', Color(0xFFF2C14E), AppColors.ink),
    ('Night cities', AppColors.ink, Colors.white),
    ('Lakes', Color(0xFF7FB8C2), AppColors.ink),
    ('Canyons', Color(0xFFE8836B), AppColors.ink),
    ('Reefs', AppColors.teal, Colors.white),
    ('Vineyards', Color(0xFFF2C14E), AppColors.ink),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 0.9,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        for (final (name, bg, fg) in _tiles)
          Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.bottomLeft,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Text(
              name,
              style: TextStyle(color: fg, fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
      ],
    );
  }
}
