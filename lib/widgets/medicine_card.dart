import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/stock_item.dart';
import '../utils/date_utils.dart';

class MedicineCard extends StatelessWidget {
  final StockItem item;
  final Widget? trailing;
  final VoidCallback? onTap;

  const MedicineCard({
    super.key,
    required this.item,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.medication, color: AppColors.primary),
        title: Text(item.medicine.name),
        subtitle: Text(
          '${item.quantity} ${item.medicine.unit}(s)  -  Exp: ${AppDateUtils.format(item.expiryDate)}',
        ),
        trailing: trailing,
      ),
    );
  }
}
