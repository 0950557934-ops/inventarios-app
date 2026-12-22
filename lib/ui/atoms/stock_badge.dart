import 'package:flutter/material.dart';
import '../../core/theme/spacing.dart';

class StockBadge extends StatelessWidget {
  final int stock;
  final int minStock;

  const StockBadge({
    super.key,
    required this.stock,
    this.minStock = 5,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final (String text, Color bg, Color fg) = switch (stock) {
      <= 0 => ('Sin stock', colors.errorContainer, colors.onErrorContainer),
      _ when stock <= minStock => (
          'Stock bajo',
          Colors.amber.withValues(alpha: 0.2),
          Colors.amber.shade900,
        ),
      _ => ('Disponible', colors.primaryContainer, colors.onPrimaryContainer),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.sm,
        vertical: Spacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(Spacing.radiusSm),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}