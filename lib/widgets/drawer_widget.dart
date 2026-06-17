import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key, this.onMenuTap});
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: SizedBox(
        height: 50,
        child: Row(
          children: [IconButton(onPressed: onMenuTap, icon: Icon(Icons.menu))],
        ),
      ),
    );
  }
}
