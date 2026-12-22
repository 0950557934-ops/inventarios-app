import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/spacing.dart';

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
      home: const _HomePlaceholderPage(),
    );
  }
}

class _HomePlaceholderPage extends StatelessWidget {
  const _HomePlaceholderPage();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventarios'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.inventory_2_outlined, size: 40, color: colors.primary),
                const SizedBox(height: Spacing.md),
                Text(
                  'App base y tema Material 3 listos',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: Spacing.sm),
                Text(
                  'Tarea 1. tema claro y oscuro.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Spacing.lg),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.check),
                  label: const Text('Probar botón'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}