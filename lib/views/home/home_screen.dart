import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../../widgets/product_card.dart';
import '../cart/cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint("HomeScreen build");
    final vm = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Home", style: TextStyle(color: Color(0xFFFCFCFC),),),
        backgroundColor: Colors.black,
        actions: [
          IconButton(onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CartScreen(),
              ),
            );
          }, icon: Icon(Icons.shopping_cart),color: Color(0xFFFCFCFC),),
          IconButton(onPressed: (){},
            icon: Icon(Icons.search_outlined),color: Color(0xFFFCFCFC),)
        ],
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            const Text(
              "October",
              style: TextStyle(
                color: Color(0xFFFCFCFC),
                fontFamily: "BodoniModa",
                fontStyle: FontStyle.italic,
                fontSize: 42,
              ),
            ),
            const Text(
              "COLLECTION",
              style: TextStyle(
                color: Color(0xFFFCFCFC),
                fontFamily: "Tenor Sans",
                fontSize: 18
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: vm.product.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 0,
                  childAspectRatio: 0.55,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    product: vm.product[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
