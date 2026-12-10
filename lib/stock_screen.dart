import 'package:flutter/material.dart';

class StockScreen extends StatefulWidget {
  final String currency;
  const StockScreen({super.key, required this.currency});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  List<Map<String, dynamic>> products = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController buyController = TextEditingController();
  final TextEditingController sellController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  void _addProduct() {
    final double? buy = double.tryParse(buyController.text);
    final double? sell = double.tryParse(sellController.text);
    final int? qty = int.tryParse(qtyController.text);
    if (nameController.text.isEmpty || buy == null || sell == null || qty == null) return;
    setState(() {
      products.add({
        'name': nameController.text,
        'buy': buy,
        'sell': sell,
        'qty': qty,
      });
      nameController.clear();
      buyController.clear();
      sellController.clear();
      qtyController.clear();
    });
    Navigator.pop(context);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Add Stock', style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'Product Name', hintStyle: TextStyle(color: Colors.grey))),
              TextField(controller: buyController, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'Buy Price', hintStyle: TextStyle(color: Colors.grey))),
              TextField(controller: sellController, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'Sell Price', hintStyle: TextStyle(color: Colors.grey))),
              TextField(controller: qtyController, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(hintText: 'Quantity', hintStyle: TextStyle(color: Colors.grey))),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: Colors.grey))),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.amber), onPressed: _addProduct, child: const Text('Add', style: TextStyle(color: Colors.black))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: products.isEmpty
          ? const Center(child: Text('No stock yet\nTap + to add product', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, i) {
                final p = products[i];
                final double profit = (p['sell'] as double) - (p['buy'] as double);
                final bool low = (p['qty'] as int) <= 3;
                return Card(
                  color: Colors.grey.shade900,
                  child: ListTile(
                    title: Text(p['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Text('Buy: ${widget.currency} ${p['buy']} | Sell: ${widget.currency} ${p['sell']} | Profit: ${widget.currency} $profit',
                        style: const TextStyle(color: Colors.grey)),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: low ? Colors.red : Colors.amber, borderRadius: BorderRadius.circular(20)),
                      child: Text('Qty: ${p['qty']} ${low ? '- LOW!' : ''}', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}