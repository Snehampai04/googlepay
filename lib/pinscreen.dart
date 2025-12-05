import 'package:flutter/material.dart';
import 'package:googlepay/checkbalance.dart';

class Pinscreen extends StatefulWidget {
  Pinscreen({Key? key}) : super(key: key);

  @override
  State<Pinscreen> createState() => _PinscreenState();
}

class _PinscreenState extends State<Pinscreen> {
  String pin = '';
  final int pinLength = 6;

  void onNumberPressed(String number) {
    if (pin.length < pinLength) {
      setState(() {
        pin += number;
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
    if (pin.length == pinLength) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Checkbalance(),));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('PIN Verified ✅')));
      setState(() {
        pin = '';
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Enter 6-digit PIN')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 100,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'CANCEL',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.grey[300],
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'State Bank of India',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'XXXX6902',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'XXXXXX6902',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                  Image(
                    image: NetworkImage(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/UPI-Logo-vector.svg/320px-UPI-Logo-vector.svg.png',
                    ),
                    height: 40,
                  ),
                ],
              ),
            ),

            Spacer(),

            Text(
              'ENTER 6-DIGIT UPI PIN',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),

            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pinLength, (index) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  margin: EdgeInsets.symmetric(horizontal: 8),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey[600]!, width: 2),
                    color: index < pin.length ? Colors.grey[800] : Colors.white,
                  ),
                );
              }),
            ),

            SizedBox(height: 48),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'UPI PIN will keep your account secure from unauthorized access. Do not share this PIN with anyone.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
            ),

            Spacer(),
            _buildKeypad(),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    return Column(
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
                    height: 72,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Center(
                      child: value == 'delete'
                          ? Icon(Icons.backspace_outlined)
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
    );
  }
}
