import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'ui/pages/inventory_page.dart';

class InventariosApp extends StatelessWidget {
  const InventariosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventarios App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const InventoryPage(),
    );
  }
}