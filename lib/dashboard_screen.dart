import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  final String currency;
  const DashboardScreen({super.key, required this.currency});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double moneyIn = 0;
  double moneyOut = 0;
  double owedToYou = 0;
  final TextEditingController amountController = TextEditingController();

  double get profit => moneyIn - moneyOut;

  void _addMoney(bool isIn) {
    final double? amount = double.tryParse(amountController.text);
    if (amount == null) return;
    setState(() {
      if (isIn) {
        moneyIn += amount;
      } else {
        moneyOut += amount;
      }
      amountController.clear();
    });
    Navigator.pop(context);
  }

  void _showAddDialog(bool isIn) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: Text(isIn ? 'Add Money In' : 'Add Money Out',
            style: const TextStyle(color: Colors.white)),
        content: TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'e.g. 500',
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            onPressed: () => _addMoney(isIn),
            child: const Text('Add', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Today - Money In',
                  style: TextStyle(color: Colors.black.withOpacity(0.7))),
              const SizedBox(height: 6),
              Text('${widget.currency} ${moneyIn.toStringAsFixed(2)}',
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                  'Profit: ${widget.currency} ${profit.toStringAsFixed(2)} | Owed: ${widget.currency} ${owedToYou.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.black)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    padding: const EdgeInsets.all(16)),
                onPressed: () => _showAddDialog(true),
                child: const Text(' + MONEY IN',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.all(16)),
                onPressed: () => _showAddDialog(false),
                child: const Text(' - MONEY OUT',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Today Summary',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Money In: ${widget.currency} ${moneyIn.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.grey)),
              Text('Money Out: ${widget.currency} ${moneyOut.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.grey)),
              Text('Profit: ${widget.currency} ${profit.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.amber)),
            ],
          ),
        ),
      ],
    );
  }
}