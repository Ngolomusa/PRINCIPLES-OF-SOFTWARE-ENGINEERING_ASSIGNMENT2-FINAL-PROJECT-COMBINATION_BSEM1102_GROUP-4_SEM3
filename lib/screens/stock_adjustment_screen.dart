import 'package:flutter/material.dart';
import '../models/stock_item.dart';
import '../services/stock_service.dart';
import '../widgets/custom_button.dart';

class StockAdjustmentScreen extends StatefulWidget {
  const StockAdjustmentScreen({super.key});

  @override
  State<StockAdjustmentScreen> createState() => _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends State<StockAdjustmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _qtyCtrl = TextEditingController();
  StockItem? _selected;
  String _reason = 'Damaged';
  bool _saving = false;
  static const _reasons = [
    'Damaged',
    'Expired',
    'Lost',
    'Returned to supplier'
  ];

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final error = await StockService.instance
        .adjustStock(_selected!.medicine, int.parse(_qtyCtrl.text), _reason);

    if (!mounted) return;
    setState(() => _saving = false);

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Stock adjusted')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final items =
        StockService.instance.stock.where((s) => s.quantity > 0).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Stock Adjustment')),
      body: items.isEmpty
          ? const Center(child: Text('No stock to adjust'))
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
                                child:
                                    Text('${s.medicine.name} (${s.quantity})'),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => _selected = v),
                      validator: (v) => v == null ? 'Select a medicine' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: 'Quantity to remove'),
                      validator: (v) {
                        final n = int.tryParse(v ?? '');
                        return n == null || n <= 0
                            ? 'Enter valid quantity'
                            : null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _reason,
                      decoration: const InputDecoration(labelText: 'Reason'),
                      items: _reasons
                          .map(
                              (r) => DropdownMenuItem(value: r, child: Text(r)))
                          .toList(),
                      onChanged: (v) => setState(() => _reason = v!),
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: _saving ? 'Saving...' : 'Adjust stock',
                      icon: Icons.tune,
                      onPressed: _save,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
