import 'package:flutter/material.dart';
import 'package:googlepay/paymentscreen.dart';

class ChatScreen extends StatelessWidget {
  final String name;
  final String number;
  final Color color;

   ChatScreen({
    super.key,
    required this.name,
    required this.number,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> messages = [
      {'type': 'sent', 'text': 'Payment to you', 'amount': '₹500', 'date': 'Yesterday, 10:08 am'},
      {'type': 'received', 'text': 'Payment to $name', 'amount': '₹1000', 'date': 'Yesterday, 10:59 pm'},
      {'type': 'sent', 'text': 'Payment to you', 'amount': '₹250', 'date': 'Yesterday, 11:56 pm'},
    ];

    return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: Row(
            children: [
              CircleAvatar(backgroundColor: color, child: Text(name[0], style:  TextStyle(color: Colors.white))),
               SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style:  TextStyle(color: Colors.black, fontSize: 17)),
                  Text(number, style:  TextStyle(color: Colors.grey[30], fontSize: 13)),
                ],
              ),
            ],
          ),
          iconTheme:  IconThemeData(color: Colors.black),
          actions:  [
            Icon(Icons.call, color: Colors.black),
            SizedBox(width: 10),
            Icon(Icons.more_vert, color: Colors.black),
            SizedBox(width: 10),
          ],
        ),
        body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding:  EdgeInsets.all(12),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    return Padding(
                      padding:  EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        crossAxisAlignment: msg['type'] == 'sent'
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.end,
                        children: [
                          Center(
                            child: Text(
                              msg['date']!,
                              style:  TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ),
                           SizedBox(height: 8),
                          Container(
                            padding:  EdgeInsets.all(15),
                            width: 230,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 5,
                                  offset:  Offset(2, 2),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(msg['text']!, style:  TextStyle(fontSize: 16)),
                                 SizedBox(height: 5),
                                Text(msg['amount']!, style:  TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                                 SizedBox(height: 5),
                                Row(
                                  children:  [
                                    Icon(Icons.check_circle, color: Colors.green, size: 16),
                                    SizedBox(width: 4),
                                    Text('Paid • 6 Nov', style: TextStyle(color: Colors.black54, fontSize: 13)),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              Container(
                padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                color: Colors.white,
                child: Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Paymentscreen(
                              name: name,
                              number: number,
                              color: color,
                              bankname: "SBI Bank",
                            ),
                          ),
                        );
                      },
                      child:  Text('Pay',style: TextStyle(color: Colors.white),),

                    ),
                     SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Message...',
                          suffixIcon: Icon(Icons.send),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
            ),
        );
    }
}