import 'package:flutter/material.dart';
import 'package:googlepay/dashboard.dart';
import 'package:googlepay/home.dart';
import 'package:lottie/lottie.dart';

class Successpage extends StatefulWidget {
  Successpage({
    super.key,
    required this.receiverName,
    required this.amount,
    required this.bankname,
    required this.datetime,
  });

  final String receiverName;
  final double amount;
  final String bankname;
  final String datetime;

  @override
  State<Successpage> createState() => _SuccesspageState();
}

class _SuccesspageState extends State<Successpage> {
  // @override
  // void initState() {
  //   super.initState();
  //   Future.delayed(const Duration(seconds: 5), () {
  //     Navigator.pushAndRemoveUntil(
  //       context,
  //       MaterialPageRoute(builder: (context) => Dashboard()),
  //       (route) => false,
  //     );
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Lottie.asset(
              "assets/lottie/json/success.json",
              height: 180,
              repeat: false,
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Payment Successful",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "₹${widget.amount.toStringAsFixed(2)} sent to ${widget.receiverName}",
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          SizedBox(height: 5),
          Text(
            "Bank: ${widget.bankname}",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: 5),
          Text(
            widget.datetime,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Dashboard()),
                (route) => false,
              );
            },
            child: Text("Done"),
          ),
        ],
      ),
    );
  }
}
