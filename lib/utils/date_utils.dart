class AppDateUtils {
  static String format(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    final month = d.month.toString().padLeft(2, '0');
    return '$day/$month/${d.year}';
  }

  static int daysUntil(DateTime d) {
    return d.difference(DateTime.now()).inDays;
  }
}
