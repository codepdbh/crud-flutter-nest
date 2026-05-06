import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ApiService {
  ApiService({required this.baseUrl});

  final String baseUrl;

  Future<List<Product>> getProducts() async {
    final res = await http.get(Uri.parse('$baseUrl/products'));
    if (res.statusCode != 200) {
      throw Exception('Error al cargar productos: ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> createProduct(Product product) async {
    final res = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('Error al crear producto: ${res.statusCode}');
    }
  }

  Future<void> updateProduct(int id, Product product) async {
    final res = await http.patch(
      Uri.parse('$baseUrl/products/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (res.statusCode != 200) {
      throw Exception('Error al actualizar producto: ${res.statusCode}');
    }
  }

  Future<void> deleteProduct(int id) async {
    final res = await http.delete(Uri.parse('$baseUrl/products/$id'));
    if (res.statusCode != 200) {
      throw Exception('Error al eliminar producto: ${res.statusCode}');
    }
  }
}
