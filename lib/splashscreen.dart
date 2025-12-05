import 'dart:async';
import 'package:flutter/material.dart';
import 'package:googlepay/entrypin.dart';

class Splashscreen extends StatefulWidget {
   Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer( Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  Entrypin()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(child: Image.asset("assets/images/gpay.png", height: 120)),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding:  EdgeInsets.only(bottom: 40),
              child: Image.asset("assets/images/google.png"),
            ),
          )
        ],
      ),
    );
  }
}
