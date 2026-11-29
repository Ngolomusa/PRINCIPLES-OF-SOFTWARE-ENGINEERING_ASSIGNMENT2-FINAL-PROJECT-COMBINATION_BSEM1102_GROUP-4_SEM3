import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../models/medicine.dart';
import '../services/stock_service.dart';
import '../utils/date_utils.dart';
import '../widgets/custom_button.dart';
import '../widgets/info_row.dart';

class MedicineDetailScreen extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailScreen({super.key, required this.medicine});

  Future<void> _delete(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete medicine?'),
        content: Text('Remove ${medicine.name} and its stock?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete')),
        ],
      ),
    );

    if (ok == true) {
      try {
        await StockService.instance.deleteMedicine(medicine.id);
        navigator.pop();
      } catch (e) {
        messenger.showSnackBar(
          SnackBar(content: Text('Could not delete: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final stock = StockService.instance.stockFor(medicine.id);
    return Scaffold(
      appBar: AppBar(title: Text(medicine.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  InfoRow(label: 'Name', value: medicine.name),
                  InfoRow(label: 'Category', value: medicine.category),
                  InfoRow(label: 'Unit', value: medicine.unit),
                  const Divider(),
                  InfoRow(
                      label: 'Quantity',
                      value: stock == null ? 'No stock' : '${stock.quantity}'),
                  InfoRow(
                      label: 'Reorder level',
                      value: stock == null ? '-' : '${stock.reorderLevel}'),
                  InfoRow(
                      label: 'Expiry',
                      value: stock == null
                          ? '-'
                          : AppDateUtils.format(stock.expiryDate)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomButton(
            label: 'Edit',
            icon: Icons.edit,
            onPressed: () async {
              await Navigator.pushNamed(
                context,
                AppRoutes.editMedicine,
                arguments: medicine,
              );
              if (context.mounted) Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _delete(context),
            icon: const Icon(Icons.delete, color: AppColors.danger),
            label:
                const Text('Delete', style: TextStyle(color: AppColors.danger)),
          ),
        ],
      ),
    );
  }
}
