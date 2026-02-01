import 'package:flutter/material.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  static const _bgDark = Color(0xFF102219);
  static const _primary = Color(0xFF13EC80);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,

      appBar: AppBar(
        backgroundColor: _bgDark,
        elevation: 0,
        title: const Text('Transaction History'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _dateHeader('Today', '-₹142.20'),
          _tile('Starbucks', 'Food & Drink', '-₹6.50'),
          _tile('Shell Fuel', 'Transport', '-₹52.00'),

          _dateHeader('Yesterday', '-₹21.45'),
          _tile('Uber Eats', 'Food & Drink', '-₹21.45'),

          _dateHeader('Oct 22', '+₹1,450.00'),
          _tile('Salary', 'Income', '+₹1,450.00', positive: true),
        ],
      ),
    );
  }

  Widget _dateHeader(String date, String total) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(date.toUpperCase(),
              style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          Text(total, style: const TextStyle(color: _primary)),
        ],
      ),
    );
  }

  Widget _tile(String title, String category, String amount,
      {bool positive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.receipt, color: _primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(category,
                    style: const TextStyle(
                        color: Colors.white60, fontSize: 12)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: positive ? _primary : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
