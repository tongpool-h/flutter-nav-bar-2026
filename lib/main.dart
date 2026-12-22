import 'package:flutter/material.dart';

import 'screens/demo_shell.dart';
import 'theme/app_colors.dart';

void main() => runApp(const NavDemoApp());

class NavDemoApp extends StatelessWidget {
  const NavDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bottom Navigation Bar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: AppColors.teal,
        scaffoldBackgroundColor: AppColors.sand,
      ),
      home: const StylePickerPage(),
    );
  }
}

/// Lists the four styles; tap one to open it.
class StylePickerPage extends StatelessWidget {
  const StylePickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bottom Navigation Bar',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink),
        ),
        backgroundColor: AppColors.sand,
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: NavStyle.values.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final style = NavStyle.values[i];
          return ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            title: Text(style.title, style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text(style.subtitle),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => DemoShell(style: style)),
            ),
          );
        },
      ),
    );
  }
}
