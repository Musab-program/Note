import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDetailed(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  static String timeAgo(DateTime dateTime) {
    final duration = DateTime.now().difference(dateTime);
    if (duration.inMinutes < 60) return 'منذ ${duration.inMinutes} دقيقة';
    return formatDetailed(dateTime);
  }
}
