import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:product_api_project/product_model.dart';

class ApiService {
  Future<List<ProductModel>> getProducts() async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/products"),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      final List products = data['products'];

      return products.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Try again');
    }
  }
}
