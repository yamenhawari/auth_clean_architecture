import 'dart:convert';
import 'package:auth_app_clean_architecture/src/features/products/data/model/product_model.dart';
import 'package:http/http.dart' as http;
import 'package:auth_app_clean_architecture/src/core/errors/exeptions.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<void> addProduct(ProductModel product);
  Future<void> deleteProduct(int productId);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final String _baseUrl = "http://localhost/coursephp/";
  final String _apiKey = 'YOUR_SECRET_API_KEY';

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final response = await http.get(
      Uri.parse("$_baseUrl/products/get_all.php"),
      headers: {"Authorization": "Bearer $_apiKey"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'success') {
        final List products = data['data'];
        return products.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException();
      }
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/products/create.php"),
      headers: {"Authorization": "Bearer $_apiKey"},
      body: product.toJson(),
    );

    if (response.statusCode != 200 ||
        jsonDecode(response.body)['status'] != 'success') {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteProduct(int productId) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/products/delete.php"),
      headers: {"Authorization": "Bearer $_apiKey"},
      body: {'id': productId.toString()},
    );

    if (response.statusCode != 200 ||
        jsonDecode(response.body)['status'] != 'success') {
      throw ServerException();
    }
  }
}
