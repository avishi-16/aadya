import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dart:async';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start timer to navigate to RegScreen after 6 seconds
    Timer(Duration(seconds: 8), () {
      Navigator.pushReplacementNamed(context, '/reg');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg3.jpg"), // <-- background image
            fit: BoxFit.cover, // cover the whole screen
            colorFilter: ColorFilter.mode(
              Color.fromRGBO(0, 0, 0, 0.4), // R, G, B, and opacity
              BlendMode.dstATop,
            ),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/logo 3.png', width: 185, height: 185),
              Text(
                "Aadya",
                style: TextStyle(
                  fontSize: 54,
                  fontStyle: FontStyle.italic,
                  fontFamily: 'cursive',
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Your Shield of Strength",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(fontSize: 23, color: Colors.pink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
