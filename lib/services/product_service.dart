import 'package:dio/dio.dart';
import 'package:mentor_ship_mvvm_task/models/product.dart';
import 'package:mentor_ship_mvvm_task/services/api_services.dart';

class ProductService {
  final ApiService _apiService = ApiService();

  Future<List<Product>> getProduct() async {
    Response response = await _apiService.dio.get("products");

    print("Status Code: ${response.statusCode}");
    print("Data Type: ${response.data.runtimeType}");
    print("Length: ${(response.data as List).length}");

    List data = response.data;

    return data.map((json) => Product.fromJson(json)).toList();
  }
}