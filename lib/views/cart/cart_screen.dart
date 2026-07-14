import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mentor_ship_mvvm_task/viewmodels/cart_viewmodel.dart';
import '../../widgets/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CartViewModel>();

    return Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Cart",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [

          const SizedBox(height: 20),

          const Text(
            "CHECKOUT",
            style: TextStyle(
              fontSize: 28,
              letterSpacing: 4,
              fontFamily: "BodoniModa",
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: ListView.builder(
              itemCount: vm.cart.length,
              itemBuilder: (_, index) {
                return CartItemCard(
                  item: vm.cart[index],
                );
              },
            ),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.discount_outlined),
            title: const Text("Add promo code"),
            onTap: () {},
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.local_shipping_outlined),
            title: Text("Delivery"),
            trailing: Text("Free"),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [

                const Text(
                  "EST. TOTAL",
                  style: TextStyle(
                    letterSpacing: 2,
                  ),
                ),

                const Spacer(),

                Text(
                  "\$${vm.total}",
                  style: const TextStyle(
                    color: Colors.orange,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              onPressed: () {},
              child: Row( mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined),
                  SizedBox(width: 8,),
                  const Text(
                    "CHECKOUT",
                    style: TextStyle(fontSize: 18, fontFamily: "BodoniModa"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}