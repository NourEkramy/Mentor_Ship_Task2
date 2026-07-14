import 'package:flutter/material.dart';
import 'package:mentor_ship_mvvm_task/models/cart_item.dart';
import 'package:provider/provider.dart';
import '../viewmodels/cart_viewmodel.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;

  const CartItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.network(
              item.product.image,
              width: 100,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  item.product.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [

                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.grey.shade200,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 16,
                        onPressed: () {
                          context
                              .read<CartViewModel>()
                              .remove(item.product);
                        },
                        icon: const Icon(Icons.remove),
                      ),
                    ),

                    const SizedBox(width: 15),

                    Text(
                      item.quantity.toString(),
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(width: 15),

                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.grey.shade200,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 16,
                        onPressed: () {
                          context
                              .read<CartViewModel>()
                              .add(item.product);
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 15),

                Text(
                  "\$${item.product.price}",
                  style: const TextStyle(
                    color: Colors.orange,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}