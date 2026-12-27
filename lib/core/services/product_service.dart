import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String baseUrl = 'https://api-inventarios-u0ss.onrender.com/products';

  static Future<List<Product>> getAll() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode != 200) throw Exception('Error al cargar productos');
    final List data = jsonDecode(res.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }

  static Future<Product> create(Product product) async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (res.statusCode != 201) throw Exception('Error al crear producto');
    return Product.fromJson(jsonDecode(res.body));
  }

  static Future<Product> update(Product product) async {
    final res = await http.put(
      Uri.parse('$baseUrl/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (res.statusCode != 200) throw Exception('Error al actualizar producto');
    return Product.fromJson(jsonDecode(res.body));
  }

  static Future<void> delete(String id) async {
    final res = await http.delete(Uri.parse('$baseUrl/$id'));
    if (res.statusCode != 200) throw Exception('Error al eliminar producto');
  }
}