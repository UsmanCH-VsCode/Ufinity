import 'package:ecommerce_shopping/components/my_button.dart';
import 'package:ecommerce_shopping/models/product.dart';
import 'package:ecommerce_shopping/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // method to remove item from cart
  void removeItmeFromCart(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Remove'),
          content: Text(
            'Are you sure you want to remove this from cart?',
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // close the dialog
              },
              child: Text(
                'No',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.read<Shop>().removeFromCart(
                  product,
                ); // this line``````````````````````````````````````````````````````
              },
              child: Text(
                'Yes',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void payButtonPressed(BuildContext context) {              // user pressed the pay button
    showDialog(context: context, builder: (context) => AlertDialog(
      content: Text("User want to Pay. Connect your app to your payment backenp"),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final cart = context
        .watch<Shop>()
        .cart; // this line`````````````````````````````````````````````````````````````

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
        title: const Text('Cart'),
      ),
      body: Column(
        children: [
          // cart items list
          Expanded(
            child: cart.isEmpty
                ? Center(child: Text("Cart is empty.."))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      // get individual items in cart
                      final cartItem = cart[index];
                      return ListTile(
                        title: Text(cartItem.name),
                        subtitle: Text(cartItem.price.toStringAsFixed(2)),
                        trailing: IconButton(
                          onPressed: () =>
                              removeItmeFromCart(context, cartItem),
                          icon: Icon(Icons.remove),
                        ),
                      );
                    },
                  ),
          ),
          // pay button
          Padding(
            padding: const EdgeInsets.all(50.0),
            child: MyButton(
              onTap: () {
                return payButtonPressed(context);
              },
              child: Center(
                child: Text(
                  "PAY NOW",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
