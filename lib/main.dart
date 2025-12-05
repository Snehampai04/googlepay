import 'package:flutter/material.dart';
import 'package:googlepay/chatscreen.dart';
import 'package:googlepay/checkbalance.dart';
import 'package:googlepay/dashboard.dart';
import 'package:googlepay/home.dart';
import 'package:googlepay/moneypage.dart';
import 'package:googlepay/payanyone.dart';
import 'package:googlepay/pin_transaction.dart';
import 'package:googlepay/profile.dart';
import 'package:googlepay/splashscreen.dart';
import 'package:googlepay/pinscreen.dart';
import 'package:googlepay/successpage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Splashscreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
