import 'package:flutter/material.dart';
import 'package:googlepay/dashboard.dart';

class Entrypin extends StatefulWidget {
   Entrypin({super.key});

  @override
  State<Entrypin> createState() => _EntrypinState();
}

class _EntrypinState extends State<Entrypin> {
  String pin = '';
  final String correctPin = '1234';

  void onNumberPressed(String value) {
    if (pin.length < 4) {
      setState(() {
        pin += value;
      });
    }
  }

  void onDeletePressed() {
    if (pin.isNotEmpty) {
      setState(() {
        pin = pin.substring(0, pin.length - 1);
      });
    }
  }

  void onSubmit() {
    if (pin == correctPin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Dashboard(initialTab: 0)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text("Incorrect PIN")),
      );
      setState(() {
        pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text("Unlock GPay",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
             SizedBox(height: 10),
             Text("Enter your 4-digit PIN",
                style: TextStyle(fontSize: 16, color: Colors.grey)),

             SizedBox(height: 30),

           
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                bool filled = index < pin.length;
                return Container(
                  margin:  EdgeInsets.all(8),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: filled ? Colors.teal : Colors.grey[300],
                  ),
                );
              }),
            ),

             SizedBox(height: 40),

            
            Column(
              children: [
                for (var row in [
                  ['1', '2', '3'],
                  ['4', '5', '6'],
                  ['7', '8', '9'],
                  ['delete', '0', 'SUBMIT'],
                ])
                  Row(
                    children: row.map((value) {
                      return Expanded(
                        child: InkWell(
                          onTap: () {
                            if (value == 'delete') {
                              onDeletePressed();
                            } else if (value == 'SUBMIT') {
                              onSubmit();
                            } else {
                              onNumberPressed(value);
                            }
                          },
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: Center(
                              child: value == 'delete'
                                  ?  Icon(Icons.backspace_outlined)
                                  : Text(
                                value,
                                style: TextStyle(
                                  fontSize: value == 'SUBMIT' ? 16 : 24,
                                  fontWeight: value == 'SUBMIT'
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
