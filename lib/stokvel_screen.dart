import 'package:flutter/material.dart';

class StokvelScreen extends StatefulWidget {
  final String currency;
  const StokvelScreen({super.key, required this.currency});

  @override
  State<StokvelScreen> createState() => _StokvelScreenState();
}

class _StokvelScreenState extends State<StokvelScreen> {
  List<Map<String, dynamic>> members = [];
  final TextEditingController nameController = TextEditingController();
  double monthlyAmount = 500;

  void _addMember() {
    if (nameController.text.isEmpty) return;
    setState(() {
      members.add({'name': nameController.text, 'paid': false});
      nameController.clear();
    });
    Navigator.pop(context);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Add Member', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: nameController,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Member Name',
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
            onPressed: _addMember,
            child: const Text('Add', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int paidCount = members.where((m) => m['paid'] == true).length;
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.amber, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Stokvel / Savings Circle',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('Monthly: ${widget.currency} ${monthlyAmount.toStringAsFixed(0)}',
                    style: const TextStyle(color: Colors.black, fontSize: 20)),
                Text('Paid: $paidCount / ${members.length} members',
                    style: const TextStyle(color: Colors.black)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...members.map((m) {
            return Card(
              color: Colors.grey.shade900,
              child: ListTile(
                title: Text(m['name'], style: const TextStyle(color: Colors.white)),
                subtitle: Text(m['paid'] ? 'PAID' : 'NOT PAID',
                    style: TextStyle(color: m['paid'] ? Colors.green : Colors.red)),
                trailing: IconButton(
                  icon: Icon(m['paid'] ? Icons.check_circle : Icons.circle_outlined,
                      color: m['paid'] ? Colors.green : Colors.grey),
                  onPressed: () {
                    setState(() {
                      m['paid'] = !(m['paid'] as bool);
                    });
                  },
                ),
              ),
            );
          }),
          if (members.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('No members yet\nTap + to add member',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey)),
            ),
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