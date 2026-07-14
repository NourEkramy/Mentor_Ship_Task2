import 'package:flutter/material.dart';
import 'package:mentor_ship_mvvm_task/viewmodels/cart_viewmodel.dart';
import 'package:mentor_ship_mvvm_task/viewmodels/home_viewmodel.dart';
import 'package:mentor_ship_mvvm_task/views/home/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [

      ChangeNotifierProvider(
        create: (_) => HomeViewModel()..loadProducts(),
      ),

      ChangeNotifierProvider(
        create: (_) => CartViewModel(),
      ),

    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Shopping App",

      home: HomeScreen(),
    ),
    );
  }
}
