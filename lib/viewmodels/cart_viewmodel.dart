import 'package:flutter/cupertino.dart';
import 'package:mentor_ship_mvvm_task/models/cart_item.dart';

import '../models/product.dart';

class CartViewModel extends ChangeNotifier {

  List<CartItem> cart = [];

  void add(Product product) {
    final index = cart.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index != -1) {
      cart[index].quantity++;
    } else {
      cart.add(
        CartItem(
          product: product,
          quantity: 1,
        ),
      );
    }

    notifyListeners();
  }

  void remove(Product product) {
    final index = cart.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index == -1) return;

    if (cart[index].quantity > 1) {
      cart[index].quantity--;
    } else {
      cart.removeAt(index);
    }

    notifyListeners();
  }

  double get total {
    double sum = 0;

    for (final item in cart) {
      sum += item.product.price * item.quantity;
    }

    return sum;
  }

}
