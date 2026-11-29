import 'dart:convert';

import 'package:bazaar/data/model/product_model.dart';
import 'package:http/http.dart' as http;

class ProductRepository {
   final String baseUrl = 'https://dummyjson.com';

   Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
    );


   if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List products = data['products'];

      return products
          .map((product) => ProductModel.fromJson(product))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}