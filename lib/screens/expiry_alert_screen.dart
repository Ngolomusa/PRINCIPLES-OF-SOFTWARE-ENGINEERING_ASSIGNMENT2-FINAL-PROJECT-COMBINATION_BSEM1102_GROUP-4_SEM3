import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../services/stock_service.dart';
import '../utils/date_utils.dart';

class ExpiryAlertScreen extends StatelessWidget {
  const ExpiryAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = StockService.instance;
    final items = [...service.expiredItems, ...service.expiringItems];
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.expiryAlert)),
      body: items.isEmpty
          ? const Center(child: Text('No expiry alerts'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final s = items[i];
                final expired = s.isExpired();
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Icon(Icons.event_busy,
                        color:
                            expired ? AppColors.danger : AppColors.warning),
                    title: Text(s.medicine.name),
                    subtitle: Text(
                        '${expired ? "Expired" : "Expires"}: ${AppDateUtils.format(s.expiryDate)}'),
                    trailing: Text('${s.quantity}'),
                  ),
                );
              },
            ),
    );
  }
}
