import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../services/stock_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  Widget _tile(IconData icon, Color color, String title, String sub) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        subtitle: Text(sub),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = StockService.instance;
    final alerts = <Widget>[
      ...s.expiredItems.map((i) => _tile(Icons.error, AppColors.danger,
          '${i.medicine.name} has expired', 'Remove it from stock')),
      ...s.expiringItems.map((i) => _tile(Icons.schedule, AppColors.warning,
          '${i.medicine.name} expires soon', 'Within 90 days')),
      ...s.lowStockItems.map((i) => _tile(
          Icons.warning,
          AppColors.warning,
          '${i.medicine.name} is low',
          '${i.quantity} left, reorder at ${i.reorderLevel}')),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: alerts.isEmpty
          ? const Center(child: Text('No notifications'))
          : ListView(padding: const EdgeInsets.all(12), children: alerts),
    );
  }
}
