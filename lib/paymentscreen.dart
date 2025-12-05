import 'package:flutter/material.dart';
import 'package:googlepay/pin_transaction.dart';

class Paymentscreen extends StatefulWidget {
  final String name;
  final String number;
  final Color color;
  final String bankname;

  Paymentscreen({
    super.key,
    required this.name,
    required this.number,
    required this.color,
    required this.bankname,
  });

  @override
  State<Paymentscreen> createState() => _PaymentscreenState();
}

class _PaymentscreenState extends State<Paymentscreen> {
  final TextEditingController _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
            icon:  Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          actions:  [
            Icon(Icons.info_outline, color: Colors.black),
            SizedBox(width: 10),
            Icon(Icons.more_vert, color: Colors.black),
            SizedBox(width: 10),
          ],
        ),

        
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                     SizedBox(height: 10),
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: widget.color,
                      child: Text(
                        widget.name[0],
                        style:  TextStyle(color: Colors.white, fontSize: 28),
                      ),
                    ),
                     SizedBox(height: 15),
                    Text(
                      "Paying ${widget.name}",
                      style:  TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                     SizedBox(height: 5),
                    Text(
                      "Banking name: ${widget.bankname}",
                      style:  TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                     SizedBox(height: 5),
                    Text(
                      widget.number,
                      style:  TextStyle(color: Colors.black87, fontSize: 14),
                    ),
                     SizedBox(height: 40),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                         Text(
                          "₹",
                          style: TextStyle(fontSize: 55, fontWeight: FontWeight.bold),
                        ),
                         SizedBox(width: 8),
                        SizedBox(
                          width: 150,
                          child: TextField(
                            controller: _amountController,
                            keyboardType:
                             TextInputType.numberWithOptions(decimal: true),
                            textAlign: TextAlign.center,
                            style:  TextStyle(
                                fontSize: 55, fontWeight: FontWeight.bold),
                            decoration:  InputDecoration(
                              border: InputBorder.none,
                              hintText: "0",
                              hintStyle:
                              TextStyle(fontSize: 55, color: Colors.black26),
                            ),
                          ),
                        ),
                      ],
                    ),

                     SizedBox(height: 10),
                    TextButton(
                      onPressed: () {},
                      child:  Text(
                        "Add note",
                        style: TextStyle(
                            color: Colors.black87, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            _buildKeypad(),
             SizedBox(height: 20),

            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin:  EdgeInsets.only(bottom: 25, right: 10),
                child: FloatingActionButton(
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    if (_amountController.text.isEmpty ||
                        double.tryParse(_amountController.text) == null ||
                        double.parse(_amountController.text) <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(content: Text("Enter valid amount")),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PinTransaction(
                          receiverName: widget.name,
                          amount: double.parse(_amountController.text),
                          bankname: widget.bankname,
                          datetime: DateTime.now().toString().substring(0, 16),
                        ),
                      ),
                    );
                  },
                  child:  Icon(Icons.arrow_forward, size: 30),
                ),
              ),
            ),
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
                      FocusScope.of(context).unfocus();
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
    );
  }

  void onDeletePressed() {
    if (_amountController.text.isNotEmpty) {
      setState(() {
        _amountController.text = _amountController.text
            .substring(0, _amountController.text.length - 1);
      });
    }
  }

  void onNumberPressed(String value) {
    setState(() {
      _amountController.text += value;
    });
  }
}
