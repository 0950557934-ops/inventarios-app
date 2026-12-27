class Product {
  final String id;
  final String name;
  final String sku;
  final int stock;
  final int minStock;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.sku,
    required this.stock,
    this.minStock = 5,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'].toString(),
        name: json['name'] ?? '',
        sku: json['sku'] ?? '',
        category: json['category'] ?? '',
        stock: (json['stock'] as num?)?.toInt() ?? 0,
        minStock: (json['minStock'] as num?)?.toInt() ?? 5,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'sku': sku,
        'category': category,
        'stock': stock,
        'minStock': minStock,
      };
}

final List<Product> sampleProducts = [
  const Product(
    id: '1',
    name: 'Teclado Mecánico',
    sku: 'TEC-001',
    stock: 15,
    category: 'Periféricos',
  ),
  const Product(
    id: '2',
    name: 'Mouse Inalámbrico',
    sku: 'MOU-014',
    stock: 3,
    category: 'Periféricos',
  ),
  const Product(
    id: '3',
    name: 'Monitor 24"',
    sku: 'MON-008',
    stock: 0,
    category: 'Pantallas',
  ),
  const Product(
    id: '4',
    name: 'Cable HDMI 2m',
    sku: 'CAB-022',
    stock: 42,
    category: 'Accesorios',
  ),
  const Product(
    id: '5',
    name: 'Silla Ergonómica',
    sku: 'SIL-003',
    stock: 4,
    category: 'Mobiliario',
  ),
];