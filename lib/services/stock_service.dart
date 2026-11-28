import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/medicine.dart';
import '../models/stock_item.dart';
import '../models/dispensing_record.dart';

class StockService {
  StockService._();
  static final StockService instance = StockService._();

  final List<Medicine> _medicines = [];
  final List<StockItem> _stock = [];
  final List<DispensingRecord> _records = [];

  String userName = 'Pharmacy Officer';
  String facilityName = 'Health Facility';

  SupabaseClient get _db => Supabase.instance.client;

  Future<void> loadMedicines() async {
    try {
      final data = await _db.from('medicines').select().order('name');
      _medicines
        ..clear()
        ..addAll(data.map((m) => Medicine.fromMap(m)));
    } catch (e) {
      debugPrint('loadMedicines failed: $e');
    }
  }

  List<Medicine> get medicines => List.unmodifiable(_medicines);
  List<StockItem> get stock => List.unmodifiable(_stock);
  List<DispensingRecord> get records => List.unmodifiable(_records);

  Future<void> loadStock() async {
    try {
      final data = await _db.from('stock_items').select();
      _stock.clear();
      for (final row in data) {
        final matches = _medicines.where((m) => m.id == row['medicine_id']);
        if (matches.isEmpty) continue;
        _stock.add(StockItem(
          medicine: matches.first,
          quantity: row['quantity'] as int,
          expiryDate: DateTime.parse(row['expiry_date'] as String),
          reorderLevel: row['reorder_level'] as int,
        ));
      }
    } catch (e) {
      debugPrint('loadStock failed: $e');
    }
  }

  String _dateOnly(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Future<void> loadRecords() async {
    try {
      final data = await _db
          .from('dispensing_records')
          .select()
          .order('created_at', ascending: true);
      _records.clear();
      for (final row in data) {
        final matches = _medicines.where((m) => m.id == row['medicine_id']);
        final med = matches.isNotEmpty
            ? matches.first
            : Medicine(
                id: '',
                name: row['medicine_name'] as String,
                category: '',
                unit: '',
              );
        _records.add(DispensingRecord(
          recordId: row['id'] as String,
          medicine: med,
          quantity: row['quantity'] as int,
          recipient: row['recipient'] as String,
          date: DateTime.parse(row['created_at'] as String).toLocal(),
        ));
      }
    } catch (e) {
      debugPrint('loadRecords failed: $e');
    }
  }

  Future<void> registerMedicine(
      String name, String category, String unit) async {
    final row = await _db
        .from('medicines')
        .insert({'name': name, 'category': category, 'unit': unit})
        .select()
        .single();
    _medicines.add(Medicine.fromMap(row));
  }

  Future<void> updateMedicine(
      Medicine old, String name, String category, String unit) async {
    await _db.from('medicines').update(
        {'name': name, 'category': category, 'unit': unit}).eq('id', old.id);

    final updated =
        Medicine(id: old.id, name: name, category: category, unit: unit);
    final mi = _medicines.indexWhere((m) => m.id == old.id);
    if (mi >= 0) _medicines[mi] = updated;
    final si = _stock.indexWhere((s) => s.medicine.id == old.id);
    if (si >= 0) {
      final s = _stock[si];
      _stock[si] = StockItem(
        medicine: updated,
        quantity: s.quantity,
        expiryDate: s.expiryDate,
        reorderLevel: s.reorderLevel,
      );
    }
  }

  Future<void> deleteMedicine(String id) async {
    await _db.from('medicines').delete().eq('id', id);
    _medicines.removeWhere((m) => m.id == id);
    _stock.removeWhere((s) => s.medicine.id == id);
  }

  StockItem? stockFor(String medicineId) {
    for (final s in _stock) {
      if (s.medicine.id == medicineId) return s;
    }
    return null;
  }

  Future<void> receiveStock(
      Medicine medicine, int qty, DateTime expiry, int reorder) async {
    final index = _stock.indexWhere((s) => s.medicine.id == medicine.id);
    final newQty = index >= 0 ? _stock[index].quantity + qty : qty;

    await _db.from('stock_items').upsert({
      'medicine_id': medicine.id,
      'quantity': newQty,
      'expiry_date': _dateOnly(expiry),
      'reorder_level': reorder,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, onConflict: 'medicine_id');

    if (index >= 0) {
      _stock[index].quantity = newQty;
      _stock[index].expiryDate = expiry;
      _stock[index].reorderLevel = reorder;
    } else {
      _stock.add(StockItem(
        medicine: medicine,
        quantity: newQty,
        expiryDate: expiry,
        reorderLevel: reorder,
      ));
    }
  }

  Future<String?> _removeStock(
      Medicine medicine, int qty, String recipientText) async {
    final index = _stock.indexWhere((s) => s.medicine.id == medicine.id);
    final item = _stock[index];
    final newQty = item.quantity - qty;
    try {
      await _db.from('stock_items').update({
        'quantity': newQty,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('medicine_id', medicine.id);

      final row = await _db
          .from('dispensing_records')
          .insert({
            'medicine_id': medicine.id,
            'medicine_name': medicine.name,
            'quantity': qty,
            'recipient': recipientText,
          })
          .select()
          .single();

      item.quantity = newQty;
      _records.add(DispensingRecord(
        recordId: row['id'] as String,
        medicine: medicine,
        quantity: qty,
        recipient: recipientText,
        date: DateTime.parse(row['created_at'] as String).toLocal(),
      ));
      return null;
    } catch (e) {
      return 'Could not save: $e';
    }
  }

  Future<String?> dispense(Medicine medicine, int qty, String recipient) async {
    final index = _stock.indexWhere((s) => s.medicine.id == medicine.id);
    if (index < 0) return 'No stock for this medicine';
    final item = _stock[index];
    if (item.isExpired()) return 'This stock is expired';
    if (qty > item.quantity) return 'Only ${item.quantity} available';
    return _removeStock(medicine, qty, recipient);
  }

  Future<String?> adjustStock(Medicine medicine, int qty, String reason) async {
    final index = _stock.indexWhere((s) => s.medicine.id == medicine.id);
    if (index < 0) return 'No stock for this medicine';
    final item = _stock[index];
    if (qty > item.quantity) return 'Only ${item.quantity} available';
    return _removeStock(medicine, qty, 'Adjustment: $reason');
  }

  void clearAll() {
    _medicines.clear();
    _stock.clear();
    _records.clear();
  }

  List<StockItem> get lowStockItems =>
      _stock.where((s) => s.isLowStock()).toList();
  List<StockItem> get expiringItems =>
      _stock.where((s) => s.isExpiringSoon()).toList();
  List<StockItem> get expiredItems =>
      _stock.where((s) => s.isExpired()).toList();

  int get totalMedicines => _medicines.length;
  int get lowStockCount => lowStockItems.length;
  int get expiringSoonCount => expiringItems.length;
  int get alertCount =>
      lowStockItems.length + expiringItems.length + expiredItems.length;
  int get totalDispensed => _records.fold(0, (sum, r) => sum + r.quantity);
}
