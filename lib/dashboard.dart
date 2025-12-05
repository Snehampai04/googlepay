import 'package:flutter/material.dart';
import 'package:googlepay/home.dart';
import 'package:googlepay/moneypage.dart';
import 'package:googlepay/profile.dart';

class Dashboard extends StatefulWidget {
  final int initialTab;
  const Dashboard({super.key, this.initialTab = 0});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late int current;

  @override
  void initState() {
    super.initState();
    current = widget.initialTab;
  }

  final List<Widget> pages = [
    Homepage(),
    Moneypage(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[current],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: current,
        onTap: (index) {
          setState(() {
            current = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.currency_rupee), label: "Money"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "You"),
        ],
      ),
    );
  }
}
