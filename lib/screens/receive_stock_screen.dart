import 'package:flutter/material.dart';
import '../constants/app_strings.dart';
import '../models/medicine.dart';
import '../services/stock_service.dart';
import '../utils/date_utils.dart';
import '../widgets/custom_button.dart';

class ReceiveStockScreen extends StatefulWidget {
  const ReceiveStockScreen({super.key});

  @override
  State<ReceiveStockScreen> createState() => _ReceiveStockScreenState();
}

class _ReceiveStockScreenState extends State<ReceiveStockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _qtyCtrl = TextEditingController();
  final _reorderCtrl = TextEditingController(text: '10');
  Medicine? _selected;
  DateTime? _expiry;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _reorderCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 365)),
      firstDate: now,
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) setState(() => _expiry = picked);
  }

  bool _saving = false;

  Future<void> _save() async {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    if (_expiry == null) {
      messenger
          .showSnackBar(const SnackBar(content: Text('Pick an expiry date')));
      return;
    }
    _saving = true;
    try {
      await StockService.instance.receiveStock(
        _selected!,
        int.parse(_qtyCtrl.text),
        _expiry!,
        int.parse(_reorderCtrl.text),
      );
      messenger.showSnackBar(const SnackBar(content: Text('Stock received')));
      navigator.pop();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Could not save: $e')));
    } finally {
      _saving = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final medicines = StockService.instance.medicines;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.receiveStock)),
      body: medicines.isEmpty
          ? const Center(child: Text('Register a medicine first'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    DropdownButtonFormField<Medicine>(
                      initialValue: _selected,
                      decoration: const InputDecoration(labelText: 'Medicine'),
                      items: medicines
                          .map((m) =>
                              DropdownMenuItem(value: m, child: Text(m.name)))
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
                      controller: _reorderCtrl,
                      keyboardType: TextInputType.number,
                      decoration:
                          const InputDecoration(labelText: 'Reorder level'),
                      validator: (v) => int.tryParse(v ?? '') == null
                          ? 'Enter a number'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_today),
                      label: Text(_expiry == null
                          ? 'Select expiry date'
                          : AppDateUtils.format(_expiry!)),
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                        label: 'Save', icon: Icons.save, onPressed: _save),
                  ],
                ),
              ),
            ),
    );
  }
}
