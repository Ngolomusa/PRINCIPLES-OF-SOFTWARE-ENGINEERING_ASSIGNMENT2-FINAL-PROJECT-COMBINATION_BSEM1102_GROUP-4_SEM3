import 'medicine.dart';

class StockItem {
  final Medicine medicine;
  int quantity;
  DateTime expiryDate;
  int reorderLevel;

  StockItem({
    required this.medicine,
    required this.quantity,
    required this.expiryDate,
    required this.reorderLevel,
  });

  bool isLowStock() {
    return quantity <= reorderLevel;
  }

  bool isExpiringSoon() {
    final today = DateTime.now();
    final warningDate = today.add(const Duration(days: 90));
    return expiryDate.isBefore(warningDate) && expiryDate.isAfter(today);
  }

  bool isExpired() {
    return expiryDate.isBefore(DateTime.now());
  }
}
