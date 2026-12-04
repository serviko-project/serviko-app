import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class DateTimeUtils {
  // Formats a TimeOfDay to 12h format
  static String formatTimeOfDayTo12Hour(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat("h:mm a").format(dt);
  }

  // Formats a DateTime to MMM dd, yyyy
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Formats a string date to 'EEE, MMM d, yyyy'
  static String formatToReadableDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('EEE, MMM d, yyyy').format(date);
    } catch (_) {
      return dateString;
    }
  }

  // Formats a 24h time to 12h format
  static String formatTo12Hour(String time24h) {
    try {
      final date = DateFormat("HH:mm").parse(time24h);
      return DateFormat("h:mm a").format(date);
    } catch (e) {
      try {
        final date = DateFormat("H:mm").parse(time24h);
        return DateFormat("h:mm a").format(date);
      } catch (_) {
        return time24h;
      }
    }
  }

  // Normalizes a time string to HH:mm format
  static String formatTo24Hour(String time) {
    try {
      final date = DateFormat("HH:mm").parse(time);
      return DateFormat("HH:mm").format(date);
    } catch (e) {
      try {
        final date = DateFormat("H:mm").parse(time);
        return DateFormat("HH:mm").format(date);
      } catch (e) {
        try {
          final date = DateFormat("h:mm a").parse(time);
          return DateFormat("HH:mm").format(date);
        } catch (_) {
          return time;
        }
      }
    }
  }

  // Payment Date on E-Receipt
  static String paymentDate(String datetime) {
    try {
      return DateFormat(
        'MMM d, yyyy | hh:mm:ss a',
      ).format(DateTime.parse(datetime).toLocal());
    } catch (_) {
      return datetime;
    }
  }

  // Formats a date string to 'dd MMM yyyy' (10 MAY 2026)
  static String formatToUppercaseCustomDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy').format(date).toUpperCase();
    } catch (_) {
      return dateString;
    }
  }

  static String formatToRelativeTime(DateTime time) {
    final localTime = time.toLocal();
    final now = DateTime.now();
    final difference = now.difference(localTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat.yMMMd().format(localTime);
    }
  }
}
