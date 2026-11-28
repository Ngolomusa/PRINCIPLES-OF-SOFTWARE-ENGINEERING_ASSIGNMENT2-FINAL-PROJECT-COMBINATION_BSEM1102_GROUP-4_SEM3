import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/stock_item.dart';
import '../services/stock_service.dart';
import '../widgets/medicine_card.dart';

class CurrentStockScreen extends StatefulWidget {
  const CurrentStockScreen({super.key});

  @override
  State<CurrentStockScreen> createState() => _CurrentStockScreenState();
}

class _CurrentStockScreenState extends State<CurrentStockScreen> {
  String _query = '';

  Color _statusColor(StockItem s) {
    if (s.isExpired()) return AppColors.danger;
    if (s.isLowStock() || s.isExpiringSoon()) return AppColors.warning;
    return AppColors.success;
  }

  String _statusText(StockItem s) {
    if (s.isExpired()) return 'Expired';
    if (s.isLowStock()) return 'Low stock';
    if (s.isExpiringSoon()) return 'Expiring soon';
    return 'OK';
  }

  @override
  Widget build(BuildContext context) {
    final items = StockService.instance.stock
        .where((s) =>
            s.medicine.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.currentStock)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: AppStrings.searchMedicine,
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No stock found'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, i) {
                      final s = items[i];
                      return MedicineCard(
                        item: s,
                        trailing: Text(
                          _statusText(s),
                          style: TextStyle(
                            color: _statusColor(s),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
