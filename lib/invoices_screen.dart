import 'package:flutter/material.dart';

class InvoicesScreen extends StatefulWidget {
  final String currency;
  const InvoicesScreen({super.key, required this.currency});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  List<Map<String, dynamic>> invoices = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  void _addInvoice() {
    if (nameController.text.isEmpty || amountController.text.isEmpty) return;
    final double? amount = double.tryParse(amountController.text);
    if (amount == null) return;
    setState(() {
      invoices.add({
        'name': nameController.text,
        'amount': amount,
        'paid': false,
      });
      nameController.clear();
      amountController.clear();
    });
    Navigator.pop(context);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('New Invoice', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Customer Name',
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Amount e.g. 500',
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            onPressed: _addInvoice,
            child: const Text('Create', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double totalOwed = 0;
    for (var inv in invoices) {
      if (inv['paid'] == false) totalOwed += inv['amount'] as double;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: invoices.isEmpty
          ? const Center(
              child: Text('No invoices yet\nTap + to create one',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16)))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(
                      'Total Owed To You: ${widget.currency} ${totalOwed.toStringAsFixed(2)}',
                      style: const TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                ...invoices.map((inv) {
                  return Card(
                    color: Colors.grey.shade900,
                    child: ListTile(
                      title: Text(inv['name'],
                          style: const TextStyle(color: Colors.white)),
                      subtitle: Text(
                          '${widget.currency} ${(inv['amount'] as double).toStringAsFixed(2)} - ${inv['paid'] ? 'PAID' : 'UNPAID'}',
                          style: TextStyle(
                              color: inv['paid'] ? Colors.green : Colors.amber)),
                      trailing: IconButton(
                        icon: Icon(
                            inv['paid'] ? Icons.check_circle : Icons.circle_outlined,
                            color: inv['paid'] ? Colors.green : Colors.grey),
                        onPressed: () {
                          setState(() {
                            inv['paid'] = !(inv['paid'] as bool);
                          });
                        },
                      ),
                    ),
                  );
                }),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}