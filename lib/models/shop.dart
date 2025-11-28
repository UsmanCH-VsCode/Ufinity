import 'package:ecommerce_shopping/models/product.dart';
import 'package:flutter/material.dart';

class Shop extends ChangeNotifier {        // data is in the shop, and template is the my product tile
  // product for sale
  final List<Product> _shop = [ // product class is a template and this variable will store all of his parameters in it. now product object have the data and this var has the objects References of Object 1, Object 2, Object 3, and Object 4 
    Product(  
      name: 'Samsung S24 Ultra',
      description: 'Experience the ultimate AI phone, featuring a Titanium frame, and a 200MP camera system that captures reality with unmatched detail.',
      price: 999.99,
      imagePath: "assets/images/s24Ultra.jpeg"
    ),
    Product(
      name: 'MackBook M4 Pro',
      description: 'Unleash unparalleled performance and lightning-fast efficiency with the Apple M4 Pro chip and up to 22 hours of battery life.',
      price: 1499.99,
      imagePath: 'assets/images/macbookM4.jpeg',
    ),
    Product(
      name: 'Ronin R-4400',
      description: 'Dive into rich, clear audio with 10 hours of non-stop music/talk time and deep, immersive bass, all in a comfortable, over-the-ear design.',
      price: 199.99,
      imagePath: 'assets/images/R-4400.jpeg',
    ),
    Product(
      name: 'Smartwatch',
      description: 'The full-featured smartwatch with a premium Stainless Steel Body and a vivid High-Definition Edge Display for an immersive wrist experience.',
      price: 299.99,
      imagePath: 'assets/images/watch10maxSmartwatch.jpg',
    ),
  ];

  // user cart
  List<Product> _cart = [];              // cart will be empty initially

  // get product list
  List<Product> get shop {               // creating the getter so that other files can read the shop and cart products
    return _shop;
  }

  // get user cart
  List<Product> get cart {
    return _cart;
  }

  // add to cart
  void addToCart(Product product) {      // adding product to cart
    _cart.add(product);
    notifyListeners();      // for updating the UI
  }

  // remove from cart
  void removeFromCart(Product product) { // removing product from cart
    _cart.remove(product);
    notifyListeners();
  }
}