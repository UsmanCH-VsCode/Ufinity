import 'package:ecommerce_shopping/models/shop.dart';
import 'package:ecommerce_shopping/pages/cart_page.dart';
import 'package:ecommerce_shopping/pages/intro_page.dart';
import 'package:ecommerce_shopping/pages/shope_page.dart';
import 'package:ecommerce_shopping/themes/light_mode.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp( ChangeNotifierProvider(
    create: (context) => Shop(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
      theme: lightModeTheme,
      routes: {
        '/intro_page': (context) => const IntroPage(),
        '/shop_page': (context) => const ShopePage(),
        '/cart_page': (context) => const CartPage(),
      },
    );
  }
}