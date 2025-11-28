import 'package:ecommerce_shopping/components/my_button.dart';
import 'package:flutter/material.dart';
// import 'package:ecommerce_shopping/themes/light_mode.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Icon
            Icon(
              Icons.shopping_bag,
              size: 120,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            SizedBox(height: 15),

            /// Title
            Text(
              'Ufinity',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 5),

            /// Subtitle
            Text(
              'Your Ultimate Shopping Companion',
              style: TextStyle(
                // fontStyle: FontStyle.italic,
                fontSize: 16,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            SizedBox(height: 40),

            /// Button
            MyButton(
              onTap: () {
                // Navigate to the next page or perform an action
                Navigator.pushNamed(context, '/shop_page');
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Start Shopping', style: TextStyle(
                    color: Theme.of(context).colorScheme.onSecondary,
                  )),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward, color: Theme.of(context).colorScheme.onSecondary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
