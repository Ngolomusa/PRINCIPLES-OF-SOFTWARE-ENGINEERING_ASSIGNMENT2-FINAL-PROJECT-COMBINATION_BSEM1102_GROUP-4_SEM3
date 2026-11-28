import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../services/stock_service.dart';
import '../utils/date_utils.dart';

class DispensingRecordsScreen extends StatelessWidget {
  const DispensingRecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = StockService.instance.records.reversed.toList();
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.dispensingRecords)),
      body: records.isEmpty
          ? const Center(child: Text('No dispensing records'))
          : ListView.builder(
              itemCount: records.length,
              itemBuilder: (_, i) {
                final r = records[i];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading:
                        const Icon(Icons.outbox, color: AppColors.info),
                    title: Text('${r.medicine.name} x ${r.quantity}'),
                    subtitle: Text(
                        'To: ${r.recipient}  -  ${AppDateUtils.format(r.date)}'),
                  ),
                );
              },
            ),
    );
  }
}
