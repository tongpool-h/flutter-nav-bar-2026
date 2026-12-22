import 'package:flutter/material.dart';

import '../nav/center_action_nav.dart';
import '../nav/floating_pill_nav.dart';
import '../nav/glass_nav.dart';
import '../nav/material3_nav.dart';
import '../theme/app_colors.dart';
import 'mock_page.dart';

enum NavStyle {
  floatingPill('1 · Floating pill', 'แถบลอยสีเข้ม แท็บที่เลือกขยายเป็นแคปซูลพร้อมชื่อ'),
  centerAction('2 · Center action button', 'ปุ่มกลางยกสูง + BottomAppBar มีรอยเว้า'),
  glass('3 · Frosted glass', 'แถบโปร่งแสงเบลอพื้นหลัง วงกลมไฮไลต์เลื่อนตาม'),
  material3('4 · Material 3 indicator', 'NavigationBar ของ Flutter + pill indicator');

  const NavStyle(this.title, this.subtitle);

  final String title;
  final String subtitle;
}

/// One screen that shows a [MockPage] with the chosen navigation bar.
class DemoShell extends StatefulWidget {
  const DemoShell({super.key, required this.style});

  final NavStyle style;

  @override
  State<DemoShell> createState() => _DemoShellState();
}

class _DemoShellState extends State<DemoShell> {
  int _index = 0;

  // Style 2 has 4 tabs (the centre button takes the 5th slot), so Trips is dropped.
  List<NavItem> get _tabs => widget.style == NavStyle.centerAction
      ? [voyaraTabs[0], voyaraTabs[1], voyaraTabs[3], voyaraTabs[4]]
      : voyaraTabs;

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final tabs = _tabs;
    // Floating bars need extendBody so content scrolls behind them.
    final floating = style == NavStyle.floatingPill || style == NavStyle.glass;

    return Scaffold(
      backgroundColor: AppColors.sand,
      extendBody: floating,
      body: MockPage(
        key: ValueKey(_index),
        title: tabs[_index].label,
        colorfulGrid: style == NavStyle.glass,
        onBack: Navigator.of(context).canPop() ? () => Navigator.of(context).pop() : null,
      ),
      bottomNavigationBar: switch (style) {
        NavStyle.floatingPill => FloatingPillNav(items: tabs, currentIndex: _index, onTap: _select),
        NavStyle.centerAction => CenterActionNav(items: tabs, currentIndex: _index, onTap: _select),
        NavStyle.glass => GlassNav(items: tabs, currentIndex: _index, onTap: _select),
        NavStyle.material3 => Material3Nav(items: tabs, currentIndex: _index, onTap: _select),
      },
      floatingActionButton: style == NavStyle.centerAction
          ? CenterActionButton(
              onPressed: () => ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(const SnackBar(content: Text('Book a trip (mock)'))),
            )
          : null,
      floatingActionButtonLocation:
          style == NavStyle.centerAction ? FloatingActionButtonLocation.centerDocked : null,
    );
  }
}
