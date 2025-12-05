import 'package:flutter/material.dart';
import 'package:googlepay/models1.dart';
import 'package:googlepay/pinscreen.dart';

class Moneypage extends StatefulWidget {
   Moneypage({super.key});

  @override
  State<Moneypage> createState() => _MoneypageState();
}

class _MoneypageState extends State<Moneypage> {
  final List<Transaction> transactions = [
    Transaction(
      iconLetter: 'A',
      title: 'Anupama S Prabhu',
      date: '6 November',
      rupees: '- ₹250',
      color: Colors.purple,
    ),
    Transaction(
      iconLetter: 'S',
      title: 'Sidharth Manoj',
      date: '4 November',
      rupees: '- ₹1000',
      color: Colors.green,
    ),
    Transaction(
      iconLetter: 'A',
      title: 'Aazim Naushad',
      date: '4 November',
      rupees: '+ ₹500',
      color: Colors.blue,
    ),
    Transaction(
      iconLetter: 'S',
      title: 'Sreejith Murali',
      date: '4 November',
      rupees: '- ₹1000',
      color: Colors.blue,
    ),
    Transaction(
      iconLetter: 'F',
      title: 'Fathima Nihala',
      date: '3 November',
      rupees: '+ ₹500',
      color: Colors.orange,
    ),
    Transaction(
      iconLetter: 'T',
      title: 'Thejas Krishna',
      date: '1 November',
      rupees: '+ ₹250',
      color: Colors.purple,
    ),
    Transaction(
      iconLetter: 'I',
      title: 'Ivin Shajan',
      date: '1 November',
      rupees: '+ ₹250',
      color: Colors.green,
    ),
    Transaction(
      iconLetter: 'L',
      title: 'Luminar Technolab',
      date: '25 October',
      rupees: '- ₹30000',
      color: Colors.grey,
    ),
    Transaction(
      iconLetter: 'A',
      title: 'Manoj Pai',
      date: '22 October',
      rupees: '+ ₹2500',
      color: Colors.purple,
    ),
    Transaction(
      iconLetter: 'A',
      title: 'Anupama S Prabhu',
      date: '20 October',
      rupees: '+ ₹250',
      color: Colors.blue,
    ),
    Transaction(
      iconLetter: 'A',
      title: 'Anupama S Prabhu',
      date: '18 October',
      rupees: '+ ₹1500',
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              SizedBox(
                height: 160,
                width: double.infinity,
                child: Image.asset("assets/images/m1.png", fit: BoxFit.fill),
              ),
      
              
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: Row(
                  children: [
                     CircleAvatar(
                      backgroundImage: AssetImage("assets/images/sbi.png"),
                      radius: 25,
                    ),
                     SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        Row(
                          children: [
                            Text(
                              "State Bank of India",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextButton(onPressed: (){
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context){
                                return Pinscreen();
                              }));
                            }, child: Text("         check balance"))
                          ],
                        ),
                        Text(
                          "....5607",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Savings account",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      
              
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: Row(
                  children: [
                     CircleAvatar(
                      backgroundImage: AssetImage("assets/images/cbi.png"),
                      radius: 25,
                    ),
                     SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        Text(
                          "CIBIL score",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Check for free, instantly",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      
               Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Text(
                  "Transaction history",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
      
              
              ListView.builder(
                shrinkWrap: true,
                physics:  NeverScrollableScrollPhysics(),
                padding:  EdgeInsets.only(bottom: 10),
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final trs = transactions[index];
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: trs.color.withOpacity(0.2),
                      child: Text(
                        trs.iconLetter,
                        style: TextStyle(
                          color: trs.color,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    title: Text(
                      trs.title,
                      style:  TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text(
                      trs.date,
                      style:  TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    trailing: Text(
                      trs.rupees,
                      style: TextStyle(
                        color: trs.rupees.contains('+')
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
