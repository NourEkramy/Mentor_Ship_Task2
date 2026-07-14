import 'package:flutter/material.dart';
import 'package:mentor_ship_mvvm_task/models/product.dart';
import 'package:mentor_ship_mvvm_task/services/product_service.dart';

class HomeViewModel extends ChangeNotifier{
  final ProductService _services = ProductService();

  List<Product> product = [];

  bool isLoading = false;

  Future<void> loadProducts() async {

    debugPrint("loadProducts started");

    isLoading = true;
    notifyListeners();

    try {

      product = await _services.getProduct();

      debugPrint("Products loaded: ${product.length}");

    } catch (e) {

      debugPrint("ERROR: $e");

    }

    isLoading = false;
    notifyListeners();
  }
}