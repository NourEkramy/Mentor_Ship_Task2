import 'package:mentor_ship_mvvm_task/models/product.dart';

class CartItem {
  final Product product;

  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1
  });
}
