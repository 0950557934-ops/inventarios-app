import 'package:flutter/material.dart';
import '../../core/models/product.dart';
import '../../core/theme/spacing.dart';
import '../atoms/app_text_field.dart';
import '../moleculas/empty_state.dart';
import '../moleculas/product_card.dart';
import 'product_form_page.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  final TextEditingController _searchController = TextEditingController();
  late List<Product> _products;
  String _query = '';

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

  List<Product> get _filteredProducts {
    if (_query.isEmpty) return _products;
    return _products.where((p) {
      return p.name.toLowerCase().contains(_query) ||
          p.sku.toLowerCase().contains(_query);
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
          children: [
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
            const SizedBox(height: Spacing.md),
            Expanded(
              child: items.isEmpty
                  ? EmptyState(
                      icon: Icons.search_off,
                      title: 'Sin resultados',
                      message: 'No encontramos productos para "$_query".',
                      actionLabel: 'Limpiar búsqueda',
                      onAction: () => _searchController.clear(),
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