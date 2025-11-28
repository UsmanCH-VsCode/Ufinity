import 'package:flutter/material.dart';

class MyListtile extends StatelessWidget {
  final String title;
  final IconData icon;
  final void Function()? onTap;
  const MyListtile({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.grey),
        title: Text(title),
      ),
    );
  }
}
