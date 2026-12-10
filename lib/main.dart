import 'package:flutter/material.dart';

void main() {
  runApp(const VariaApp());
}

class VariaApp extends StatelessWidget {
  const VariaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VARIA',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.amber,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.amber,
          unselectedItemColor: Colors.grey,
        ),
      ),
      home: const VariaHome(),
    );
  }
}

class VariaHome extends StatefulWidget {
  const VariaHome({super.key});

  @override
  State<VariaHome> createState() => _VariaHomeState();
}

class _VariaHomeState extends State<VariaHome> {
  int index = 0;
  String currency = 'R';
  String lang = 'English';

  final List<String> currencies = ['R', '\$', '€', '£', '₦', 'KSh'];
  final List<String> languages = [
    'English',
    'Zulu',
    'Sotho',
    'Tsonga',
    'Afrikaans',
    'Xhosa',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VARIA',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        actions: [
          DropdownButton<String>(
            value: currency,
            dropdownColor: Colors.black,
            underline: const SizedBox(),
            icon: const Icon(Icons.attach_money, color: Colors.amber),
            items: currencies
                .map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Text(
                      c,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  currency = value;
                });
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'INVOICES'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'STOKVEL'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'STOCK'),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (index == 0) {
      return _buildDashboard();
    }
    if (index == 1) {
      return _buildInvoices();
    }
    if (index == 2) {
      return _buildStokvel();
    }
    return _buildStock();
  }

  Widget _buildDashboard() {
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
              Text(
                'Today - Money In',
                style: TextStyle(
                  color: Colors.black.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$currency 0.00',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Profit: R0.00 | Owed to you: R0.00',
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _infoCard('Language', lang)),
            const SizedBox(width: 12),
            Expanded(child: _infoCard('Currency', currency)),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'VARIA v1.0 - Steve Tshwete Phase',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 4),
        const Text(
          'Invoices | Stock | Stokvel | Budget',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 20),
        const Text(
          'Language:',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: languages.map((l) {
            final bool selected = l == lang;
            return ChoiceChip(
              label: Text(l),
              selected: selected,
              selectedColor: Colors.amber,
              backgroundColor: Colors.grey.shade900,
              labelStyle: TextStyle(
                color: selected ? Colors.black : Colors.white,
              ),
              onSelected: (v) {
                setState(() {
                  lang = l;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoices() {
    return const Center(
      child: Text(
        'INVOICES\nCreate + Send via WhatsApp',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget _buildStokvel() {
    return const Center(
      child: Text(
        'STOKVEL / SAVINGS CIRCLE\nWho paid, who is next',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget _buildStock() {
    return const Center(
      child: Text(
        'STOCK\nLow stock alerts',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}