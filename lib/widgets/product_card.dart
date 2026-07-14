import 'package:flutter/material.dart';
import 'package:mentor_ship_mvvm_task/models/product.dart';
import 'package:mentor_ship_mvvm_task/viewmodels/cart_viewmodel.dart';
import 'package:provider/provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          print("Product tapped");
          context.read<CartViewModel>().add(product);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 0.8,
              child: Image.network(
                product.image,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontFamily: "BodoniModa"),
            ),
            const SizedBox(height: 4),
            Text(
              "\$${product.price}",
              style: const TextStyle(color: Colors.white, fontFamily: "BodoniModa"),
            ),
          ],
        ),
      ),
    );
  }
}
