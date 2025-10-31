import 'package:intl/intl.dart';
import 'package:sworn_app/core/utils/app_logger.dart';

class Helpers{

  String convertToIsoUtc(String inputDate, {String time = "15:30:00"}) {
    try {
      final parts = inputDate.split('-');
      if (parts.length != 3) throw FormatException("Invalid date format");

      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final localDateTime = DateTime(year, month, day, 15, 30);
      return localDateTime.toUtc().toIso8601String();
    } catch (e) {
      AppLogger.instance.e('Invalid date format: $inputDate');
      return inputDate;
    }
  }


  static String timeAgo(DateTime date) {
    final Duration diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) {
      return '${diff.inSeconds}s ago';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return DateFormat('dd MMM').format(date);
    }
  }

  static String streakDays(String createdAt, String? startDate) {
    if (startDate == null || startDate.isEmpty) return '0 days';

    final created = DateTime.parse(createdAt);
    final start = DateTime.parse(startDate);

    final diff = start.difference(created).inDays;
    return '${diff.abs()} days';
  }

  String formatDate(DateTime dateString) {
    // DateTime date = DateTime.parse(dateString);
    return DateFormat('dd-MM-yyyy').format(dateString);
  }
}