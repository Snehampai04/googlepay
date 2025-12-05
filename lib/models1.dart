import 'dart:ui';

class Transaction {
  final String iconLetter;
  final String title;
  final String date;
  final String rupees;
  final Color color;

  Transaction({
    required this.iconLetter,
    required this.title,
    required this.date,
    required this.rupees,
    required this.color,
  });
}
