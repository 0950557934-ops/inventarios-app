import 'package:flutter/material.dart';
import '../../core/theme/spacing.dart';
import '../atoms/stock_badge.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String sku;
  final int stock;
  final int minStock;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.name,
    required this.sku,
    required this.stock,
    this.minStock = 5,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(Spacing.radiusMd),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colors.surfaceContainerHighest,
                child: Icon(Icons.inventory_2_outlined, color: colors.primary),
              ),
              const SizedBox(width: Spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: Spacing.xs),
                    Text(
                      'SKU: $sku • Cantidad: $stock',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: Spacing.sm),
              StockBadge(stock: stock, minStock: minStock),
            ],
          ),
        ),
      ),
    );
  }
}