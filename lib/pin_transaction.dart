import 'package:flutter/material.dart';
import 'package:googlepay/successpage.dart';

class PinTransaction extends StatefulWidget {
  final String receiverName;
  final double amount;
  final String? bankname;
  final String? datetime;

  const PinTransaction({
    super.key,
    required this.receiverName,
    required this.amount,
    this.bankname,
    this.datetime,
  });

  @override
  State<PinTransaction> createState() => _PinTransactionState();
}

class _PinTransactionState extends State<PinTransaction> {
  String pin = '';
  final int pinLength = 6;

  void onNumberPressed(String value) {
    if (pin.length < pinLength) {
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
    if (pin.length == pinLength) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Successpage(
            receiverName: widget.receiverName,
            amount: widget.amount,
            bankname: widget.bankname ?? "",
            datetime: widget.datetime ?? "",
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter 6-digit UPI PIN")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        body: Column(
          children: [
            const SizedBox(height: 40),

            // BANK NAME
            Text(
              widget.bankname ?? "Your Bank",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "XXXX9876",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 20),

            // TRANSACTION BOX
            Container(
              color: Colors.grey[300],
              padding: const EdgeInsets.all(16.0),
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("To: ${widget.receiverName}",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                  Text("₹${widget.amount.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Enter your UPI PIN",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 20),

            // PIN DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pinLength, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index < pin.length
                        ? Colors.green
                        : Colors.grey[400],
                  ),
                );
              }),
            ),

            const SizedBox(height: 40),

            // KEYPAD
            Expanded(
              child: _buildKeypad(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    return SingleChildScrollView(
      child: Column(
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
                            ? const Icon(Icons.backspace_outlined)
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
    );
  }
}