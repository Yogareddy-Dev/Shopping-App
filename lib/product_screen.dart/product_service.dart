import 'dart:convert';

import 'package:shoopingapp/product_screen.dart/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final baseUrl = 'https://dummyjson.com';

  Future<List<ProductModel>> fetchProducts(String category) async {
    try {
      final Uri url;

      if (category == 'all') {
        url = Uri.parse("$baseUrl/products?skip=0&limit=200");
      } else {
        url = Uri.parse("$baseUrl/products/category/$category");
      }

      final res = await http.get(url);

      if (res.statusCode == 200) {
        final List products = jsonDecode(res.body)['products'];
        return products.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception("Error: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String> addProduct(ProductModel product) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(product.toJson()),
      );
      if (res.statusCode == 200 || res.statusCode == 201) {
        return "Product added succesfully";
      } else {
        return "${res.statusCode}";
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> deleteProduct(String id) async {
    await http.delete(Uri.parse('$baseUrl/products?$id'));
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final res = await http.get(
        Uri.parse("$baseUrl/products/search?q=$query"),
      );
      if (res.statusCode == 200) {
        final List products = jsonDecode(res.body)['products'];
        return products.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception("Error: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
