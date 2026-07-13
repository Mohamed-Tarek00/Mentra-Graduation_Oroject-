import 'package:intl/intl.dart';

String formatTaskDate(DateTime date) {
  final now = DateTime.now();

  final today = DateTime(now.year, now.month, now.day);
  final target = DateTime(date.year, date.month, date.day);

  final difference = target.difference(today).inDays;

  if (difference == 0) {
    return 'TODAY';
  }

  if (difference == 1) {
    return 'TOMORROW';
  }

  return DateFormat('d MMM').format(date);
}
