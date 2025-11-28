import 'package:ecommerce_shopping/components/my_drawer.dart';
import 'package:ecommerce_shopping/components/my_product_tile.dart';
import 'package:ecommerce_shopping/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopePage extends StatelessWidget {
  const ShopePage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<Shop>().shop; // getting the shop data from provider

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
        title: const Text('Shop'),
        // cart button on bar
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6.0),
            child: IconButton(
              onPressed: () => Navigator.pushNamed(context, '/cart_page'), 
              icon: Icon(Icons.shopping_cart_outlined)),
          )
        ],
      ),
      drawer: MyDrawer(),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: ListView(
        children: [
          SizedBox(height: 20),
          // shop subtitle
          Padding(
            padding: const EdgeInsets.only(top: 25, left: 25, right: 25, bottom: 5),
            child: Center(
              child: Text(
                'Pick favorite products from premium selection',
                style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
              ),
            ),
          ),

          // product list
          SizedBox(
            height: 600,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return MyProductTile(product: products[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
