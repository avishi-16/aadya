import 'package:flutter/material.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;

  CommonAppBar({this.height = kToolbarHeight});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color.fromARGB(255, 236, 218, 255), // match your theme
      centerTitle: true,
      elevation: 4,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/logo 3.png', width: 88, height: 88),
          SizedBox(width: 10),
          Text(
            'Aadya',
            style: TextStyle(
              fontFamily: 'cursive',
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
