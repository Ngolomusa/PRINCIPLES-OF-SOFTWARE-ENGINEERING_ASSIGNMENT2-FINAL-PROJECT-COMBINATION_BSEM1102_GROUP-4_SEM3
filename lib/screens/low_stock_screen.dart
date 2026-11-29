import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../services/stock_service.dart';

class LowStockScreen extends StatelessWidget {
  const LowStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = StockService.instance.lowStockItems;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.lowStockReport)),
      body: items.isEmpty
          ? const Center(child: Text('No low stock items'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final s = items[i];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading:
                        const Icon(Icons.warning, color: AppColors.warning),
                    title: Text(s.medicine.name),
                    subtitle: Text(
                        'Left: ${s.quantity} ${s.medicine.unit}(s)  -  Reorder at ${s.reorderLevel}'),
                  ),
                );
              },
            ),
    );
  }
}
