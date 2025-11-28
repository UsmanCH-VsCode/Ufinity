import 'package:ecommerce_shopping/components/my_listtile.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(child: Icon(
                Icons.shopping_bag,
                size: 80,
                color: Theme.of(context).colorScheme.inversePrimary,
              )),
              SizedBox(height: 15),
              Column(
                children: [
                  MyListtile(title: "Shop", icon: Icons.home, onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/shop_page');
                  }),
                  MyListtile(title: 'Cart', icon: Icons.shopping_cart, onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/cart_page');  
                  },)
                ],
              )
            ],
          ),
          Column(
            children: [
              MyListtile(title: 'Exit', icon: Icons.logout, onTap: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(context, '/intro_page', (route) => false);    // this will clear the navigation stack
              },),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Text(
                  '© 2025 Ufinity',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}