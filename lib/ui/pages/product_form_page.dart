import 'package:flutter/material.dart';
import '../../core/models/product.dart';
import '../../core/theme/spacing.dart';
import '../atoms/app_button.dart';
import '../atoms/app_text_field.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _skuController;
  late final TextEditingController _categoryController;
  late final TextEditingController _stockController;
  late final TextEditingController _minStockController;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _skuController = TextEditingController(text: p?.sku ?? '');
    _categoryController = TextEditingController(text: p?.category ?? '');
    _stockController = TextEditingController(text: p?.stock.toString() ?? '0');
    _minStockController =
        TextEditingController(text: p?.minStock.toString() ?? '5');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _categoryController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final result = Product(
      id: widget.product?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      sku: _skuController.text.trim().toUpperCase(),
      category: _categoryController.text.trim(),
      stock: int.parse(_stockController.text.trim()),
      minStock: int.parse(_minStockController.text.trim()),
    );

    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(Spacing.md),
          children: [
            AppTextField(
              controller: _nameController,
              label: 'Nombre del producto',
              hint: 'Ej: Teclado Mecánico',
              prefixIcon: Icons.inventory_2_outlined,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Ingresa un nombre' : null,
            ),
            const SizedBox(height: Spacing.md),
            AppTextField(
              controller: _skuController,
              label: 'SKU / Código',
              hint: 'Ej: TEC-001',
              prefixIcon: Icons.qr_code,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Ingresa el SKU' : null,
            ),
            const SizedBox(height: Spacing.md),
            AppTextField(
              controller: _categoryController,
              label: 'Categoría',
              hint: 'Ej: Periféricos',
              prefixIcon: Icons.category_outlined,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Ingresa la categoría'
                  : null,
            ),
            const SizedBox(height: Spacing.md),
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _stockController,
                    label: 'Stock actual',
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.numbers,
                    validator: (v) {
                      final n = int.tryParse(v?.trim() ?? '');
                      if (n == null || n < 0) return 'Número válido';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: Spacing.md),
                Expanded(
                  child: AppTextField(
                    controller: _minStockController,
                    label: 'Stock mínimo',
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.warning_amber_outlined,
                    validator: (v) {
                      final n = int.tryParse(v?.trim() ?? '');
                      if (n == null || n < 0) return 'Número válido';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: Spacing.xl),
            AppButton(
              label: _isEditing ? 'Guardar cambios' : 'Agregar producto',
              icon: Icons.save_outlined,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}