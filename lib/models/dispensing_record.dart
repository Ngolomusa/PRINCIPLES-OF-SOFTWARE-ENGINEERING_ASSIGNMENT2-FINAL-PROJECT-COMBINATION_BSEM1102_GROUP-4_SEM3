import 'medicine.dart';

class DispensingRecord {
  final String recordId;
  final Medicine medicine;
  final int quantity;
  final String recipient;
  final DateTime date;

  DispensingRecord({
    required this.recordId,
    required this.medicine,
    required this.quantity,
    required this.recipient,
    required this.date,
  });
}
