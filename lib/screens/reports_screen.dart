import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_strings.dart';
import '../services/stock_service.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  Widget _tile(BuildContext context, String title, String sub, IconData icon,
      Color color, String route) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(title),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = StockService.instance;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reports)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(context, AppStrings.lowStockReport,
              '${s.lowStockCount} item(s)', Icons.warning, AppColors.warning,
              AppRoutes.lowStock),
          _tile(context, AppStrings.expiryAlert,
              '${s.expiringSoonCount + s.expiredItems.length} item(s)',
              Icons.event_busy, AppColors.danger, AppRoutes.expiry),
          _tile(context, AppStrings.dispensingRecords,
              '${s.records.length} record(s)', Icons.outbox, AppColors.info,
              AppRoutes.records),
        ],
      ),
    );
  }
}
