import 'package:flutter/material.dart';

class CommonBottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: const Color.fromARGB(255, 236, 218, 255),
      elevation: 4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // equal spacing
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
            icon: Image.asset('assets/homeicon.png'),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/msg');
            },
            icon: Image.asset('assets/chaticon.png'),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/help');
            },
            icon: Image.asset('assets/helpline.png'),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/contacts');
            },
            icon: Image.asset('assets/peopleicon.png'),
          ),
        ],
      ),
    );
  }
}
