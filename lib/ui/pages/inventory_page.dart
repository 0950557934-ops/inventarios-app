import 'package:flutter/material.dart';
import '../../core/models/product.dart';
import '../../core/theme/spacing.dart';
import '../atoms/app_text_field.dart';
import '../moleculas/empty_state.dart';
import '../moleculas/product_card.dart';
import '../moleculas/stat_card.dart';
import 'product_form_page.dart';

enum StockFilter { all, available, low, out }

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  final TextEditingController _searchController = TextEditingController();
  late List<Product> _products;
  String _query = '';
  StockFilter _selectedFilter = StockFilter.all;

  @override
  void initState() {
    super.initState();
    _products = List.from(sampleProducts);
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _totalProducts => _products.length;
  int get _totalUnits => _products.fold(0, (sum, p) => sum + p.stock);
  int get _lowStockCount =>
      _products.where((p) => p.stock > 0 && p.stock <= p.minStock).length;
  int get _outOfStockCount => _products.where((p) => p.stock <= 0).length;

  List<Product> get _filteredProducts {
    return _products.where((p) {
      final matchesQuery = _query.isEmpty ||
          p.name.toLowerCase().contains(_query) ||
          p.sku.toLowerCase().contains(_query);

      final matchesFilter = switch (_selectedFilter) {
        StockFilter.all => true,
        StockFilter.available => p.stock > p.minStock,
        StockFilter.low => p.stock > 0 && p.stock <= p.minStock,
        StockFilter.out => p.stock <= 0,
      };

      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<void> _openForm({Product? product}) async {
    final result = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormPage(product: product),
      ),
    );

    if (result == null) return;

    setState(() {
      if (product == null) {
        _products.insert(0, result);
      } else {
        final index = _products.indexWhere((p) => p.id == product.id);
        if (index != -1) _products[index] = result;
      }
    });
  }

  void _deleteProduct(Product product) {
    setState(() {
      _products.removeWhere((p) => p.id == product.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} eliminado')),
    );
  }

  void _showProductDetail(Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(product.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SKU: ${product.sku}'),
            const SizedBox(height: Spacing.xs),
            Text('Categoría: ${product.category}'),
            const SizedBox(height: Spacing.xs),
            Text('Stock actual: ${product.stock}'),
            const SizedBox(height: Spacing.xs),
            Text('Stock mínimo: ${product.minStock}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteProduct(product);
            },
            child: Text(
              'Eliminar',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _openForm(product: product);
            },
            child: const Text('Editar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Productos',
                value: '$_totalProducts',
                icon: Icons.inventory_2_outlined,
                color: colors.primary,
              ),
            ),
            const SizedBox(width: Spacing.sm),
            Expanded(
              child: StatCard(
                label: 'Unidades',
                value: '$_totalUnits',
                icon: Icons.layers_outlined,
                color: colors.tertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: Spacing.sm),
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Stock bajo',
                value: '$_lowStockCount',
                icon: Icons.warning_amber_outlined,
                color: Colors.amber.shade800,
              ),
            ),
            const SizedBox(width: Spacing.sm),
            Expanded(
              child: StatCard(
                label: 'Sin stock',
                value: '$_outOfStockCount',
                icon: Icons.error_outline,
                color: colors.error,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    final filters = [
      (StockFilter.all, 'Todos'),
      (StockFilter.available, 'Disponible'),
      (StockFilter.low, 'Stock bajo'),
      (StockFilter.out, 'Sin stock'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((item) {
          final filter = item.$1;
          final label = item.$2;
          return Padding(
            padding: const EdgeInsets.only(right: Spacing.sm),
            child: ChoiceChip(
              label: Text(label),
              selected: _selectedFilter == filter,
              onSelected: (_) => setState(() => _selectedFilter = filter),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() => _selectedFilter = StockFilter.all);
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummarySection(context),
            const SizedBox(height: Spacing.md),
            AppTextField(
              controller: _searchController,
              label: 'Buscar producto',
              hint: 'Nombre o SKU...',
              prefixIcon: Icons.search,
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => _searchController.clear(),
                    )
                  : null,
            ),
            const SizedBox(height: Spacing.sm),
            _buildFilterChips(),
            const SizedBox(height: Spacing.md),
            Expanded(
              child: items.isEmpty
                  ? EmptyState(
                      icon: Icons.filter_alt_off_outlined,
                      title: 'Sin resultados',
                      message:
                          'No encontramos productos con los filtros actuales.',
                      actionLabel: 'Limpiar filtros',
                      onAction: _resetFilters,
                    )
                  : ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: Spacing.sm),
                      itemBuilder: (context, index) {
                        final product = items[index];
                        return ProductCard(
                          name: product.name,
                          sku: product.sku,
                          stock: product.stock,
                          minStock: product.minStock,
                          onTap: () => _showProductDetail(product),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}