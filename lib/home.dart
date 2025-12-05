import 'package:flutter/material.dart';
import 'package:googlepay/chatscreen.dart';
import 'package:googlepay/checkbalance.dart';
import 'package:googlepay/dashboard.dart';
import 'package:googlepay/moneypage.dart';
import 'package:googlepay/payanyone.dart';
import 'package:googlepay/profile.dart';
import 'package:googlepay/qrscanner.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<Map<String, dynamic>> people = [
    {
      'letter': 'S',
      'name': 'Sreejith',
      'color': Colors.green,
      'number': '+91 9876543210',
    },
    {
      'letter': 'A',
      'name': 'Anupama',
      'color': Colors.teal,
      'number': '+91 9123456789',
    },
    {
      'letter': 'A',
      'name': 'Aazim',
      'color': Colors.purple,
      'number': '+91 9998887776',
    },
    {
      'letter': 'I',
      'name': 'Ivin',
      'color': Colors.teal,
      'number': '+91 8887776665',
    },
    {
      'letter': 'A',
      'name': 'Ashlin',
      'color': Colors.grey,
      'number': '+91 7776665554',
    },
    {
      'letter': 'N',
      'name': 'Nihala',
      'color': Colors.green,
      'number': '+91 6665554443',
    },
    {
      'letter': 'A',
      'name': 'Arjun T P',
      'color': Colors.purple,
      'number': '+91 5554443332',
    },
    {
      'letter': 'M',
      'name': 'Manoj',
      'color': Colors.teal,
      'number': '+91 9443332221',
    },
    {
      'letter': 'T',
      'name': 'Thejas',
      'color': Colors.green,
      'number': '+91 6332221110',
    },
    {
      'letter': 'A',
      'name': 'Allenxavier',
      'color': Colors.blue,
      'number': '+91 9990001112',
    },
    {
      'letter': 'A',
      'name': 'Anu',
      'color': Colors.redAccent,
      'number': '+91 8889990001',
    },
    {
      'letter': 'R',
      'name': 'Roshna',
      'color': Colors.blueGrey,
      'number': '+91 7778889990',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        hintText: "Pay friends and merchants",
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Dashboard(initialTab: 2),
                      ),
                    ),
                    child: CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Text("S", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/img.png",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _QuickAction(
                    icon: Icons.qr_code_scanner_outlined,
                    label: "Scan any\nQR code",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Qrscanner()),
                    ),
                  ),
                  _QuickAction(
                    icon: Icons.person,
                    label: "Pay\nanyone",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PayAnyone()),
                    ),
                  ),
                  _QuickAction(
                    icon: Icons.account_balance_outlined,
                    label: "Bank\ntransfer",
                    onTap: () {},
                  ),
                  _QuickAction(
                    icon: Icons.phone_android,
                    label: "Mobile\nrecharge",
                    onTap: () {},
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                "    People",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 4,
                ),
                itemCount: people.length,
                itemBuilder: (context, index) {
                  final person = people[index];
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          name: person['name'],
                          number: person['number'],
                          color: person['color'],
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: person['color'],
                          child: Text(
                            person['letter'],
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          person['name'],
                          style: TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 20),

              Text(
                "    Bills & recharges",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _BillItem(
                    icon: Icons.phone_android_outlined,
                    label: "Mobile\nrecharge",
                  ),
                  _BillItem(
                    icon: Icons.lightbulb_outline,
                    label: "Electricity\n.",
                  ),
                  _BillItem(icon: Icons.tv, label: "DTH/Cable\nTV"),
                  _BillItem(
                    icon: Icons.car_crash_outlined,
                    label: "FASTag\nrecharge",
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                "    Offers & rewards",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _OfferItem(letter: "R", label: "Rewards"),
                  _OfferItem(letter: "O", label: "Offers"),
                  _OfferItem(letter: "R", label: "Referrals"),
                ],
              ),

              SizedBox(height: 25),

              Text(
                "    Manage your money",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),

              Padding(
                padding:  EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding:  EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color:  Color(0xFFF3F7FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.receipt_long,
                              size: 30,
                              color: Colors.blue,
                            ),
                             SizedBox(height: 12),
                
                             Text(
                              "Personal loan",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                
                             SizedBox(height: 6),
                
                            Text(
                              "Up to ₹10 lakh,\ninstant approval",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                                height: 1.3,
                              ),
                            ),
                
                             SizedBox(height: 12),
                
                            Text(
                              "Apply now",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.blue[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                
                     SizedBox(width: 12),
                
                    Expanded(
                      child: Container(
                        padding:  EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color:  Color(0xFFF3F7FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.water_drop_outlined,
                              size: 30,
                              color: Colors.blue,
                            ),
                             SizedBox(height: 12),
                
                             Text(
                              "Gold loan",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                
                             SizedBox(height: 6),
                
                            Text(
                              "Interest rate starting\nat 0.96% monthly",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                                height: 1.3,
                              ),
                            ),
                
                             SizedBox(height: 12),
                
                            Text(
                              "Apply now",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.blue[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 16,),
              _MoneyOptionRow(
                icon: Icons.speed,
                text: "Check your CIBIL score for free",
                onTap: () {},
              ),
              _MoneyOptionRow(
                icon: Icons.timer_sharp,
                text: "See transaction history",
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => Dashboard(initialTab: 1)),
                ),
              ),
              _MoneyOptionRow(
                icon: Icons.home,
                text: "Check bank balance",
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => Dashboard(initialTab: 1)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  _QuickAction({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FloatingActionButton(
          heroTag: label,
          backgroundColor: Colors.teal,
          onPressed: onTap,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13),
        ),
      ],
    );
  }
}

class _BillItem extends StatelessWidget {
  final IconData icon;
  final String label;
  _BillItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.blue,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13),
        ),
      ],
    );
  }
}

class _OfferItem extends StatelessWidget {
  final String letter;
  final String label;
  _OfferItem({required this.letter, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.teal[300],
          child: Text(letter, style: TextStyle(color: Colors.white)),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 13)),
      ],
    );
  }
}

class _MoneyOptionRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  _MoneyOptionRow({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Icon(icon, color: Colors.teal),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
