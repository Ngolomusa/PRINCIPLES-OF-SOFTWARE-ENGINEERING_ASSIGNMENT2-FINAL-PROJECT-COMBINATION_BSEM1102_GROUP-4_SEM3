import 'package:flutter/material.dart';
import '../constants/app_strings.dart';
import '../models/stock_item.dart';
import '../services/stock_service.dart';
import '../widgets/custom_button.dart';

class DispenseScreen extends StatefulWidget {
  const DispenseScreen({super.key});

  @override
  State<DispenseScreen> createState() => _DispenseScreenState();
}

class _DispenseScreenState extends State<DispenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _qtyCtrl = TextEditingController();
  final _recipientCtrl = TextEditingController();
  StockItem? _selected;
  bool _saving = false;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _recipientCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final error = await StockService.instance.dispense(
      _selected!.medicine,
      int.parse(_qtyCtrl.text),
      _recipientCtrl.text.trim(),
    );

    if (!mounted) return;
    setState(() => _saving = false);

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Medicine dispensed')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final items =
        StockService.instance.stock.where((s) => s.quantity > 0).toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.dispenseMedicine)),
      body: items.isEmpty
          ? const Center(child: Text('No stock available to dispense'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    DropdownButtonFormField<StockItem>(
                      initialValue: _selected,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Medicine'),
                      items: items
                          .map((s) => DropdownMenuItem(
                                value: s,
                                child: Text(
                                    '${s.medicine.name} (${s.quantity} ${s.medicine.unit})'),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => _selected = v),
                      validator: (v) => v == null ? 'Select a medicine' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Quantity'),
                      validator: (v) {
                        final n = int.tryParse(v ?? '');
                        return n == null || n <= 0
                            ? 'Enter valid quantity'
                            : null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _recipientCtrl,
                      decoration: const InputDecoration(
                          labelText: 'Recipient (patient or ward)'),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Enter recipient'
                          : null,
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: _saving ? 'Saving...' : 'Dispense',
                      icon: Icons.outbox,
                      onPressed: _save,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
