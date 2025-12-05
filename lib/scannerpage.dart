import 'package:flutter/material.dart';
import 'package:googlepay/profile.dart';
import 'package:googlepay/qrscanner.dart';

class Scannerpage extends StatelessWidget {
  Scannerpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);

            },
          ),
      
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 20),
      
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.teal,
                        child: Text(
                          "S",
                          style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Sneha",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      
              SizedBox(height: 25),
      
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.all(20),
                child: Image.asset(
                  "assets/images/scanner.png",
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
      
              Text(
                "Scan to pay with any UPI app",
                style: TextStyle(color: Colors.black),
              ),
              SizedBox(height: 20),
      
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      child: Image.asset(
                        "assets/images/sbi.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 10),
      
                    Text(
                      "State Bank of India",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text("UPI ID: sneha@oksbi", style: TextStyle(color: Colors.black)),
      
              Spacer(),
      
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context){
                       return Qrscanner();
                      }));
                    },
                    icon: Icon(Icons.qr_code_scanner, color: Colors.blue),
                    label: Text(
                      "Open scanner",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.share, color: Colors.white),
                    label: Text(
                      "Share QR code",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
      
              SizedBox(height: 25),
      
              Text(
                "POWERED BY UPI",
                style: TextStyle(color: Colors.white70, letterSpacing: 2),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
