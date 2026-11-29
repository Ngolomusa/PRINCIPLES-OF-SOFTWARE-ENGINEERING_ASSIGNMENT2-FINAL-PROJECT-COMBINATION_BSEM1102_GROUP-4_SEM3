import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _steps = [
    ['1. Register a medicine', 'Add its name, category and unit.'],
    ['2. Receive stock', 'Choose the medicine, quantity, expiry and reorder level.'],
    ['3. Dispense', 'Select a medicine, quantity and recipient.'],
    ['4. Check reports', 'See low stock, expiry alerts and dispensing records.'],
    ['5. Adjust stock', 'Remove damaged, lost or expired items.'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: _steps
            .map((s) => Card(
                  child: ListTile(title: Text(s[0]), subtitle: Text(s[1])),
                ))
            .toList(),
      ),
    );
  }
}
