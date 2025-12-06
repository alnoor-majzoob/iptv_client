import 'package:intl/intl.dart';

/// Formats a [DateTime] object into a String.
///
/// [date]: The DateTime object to format.
/// [pattern]: Optional pattern (e.g., 'yyyy-MM-dd'). Defaults to 'MMM d, y'.
/// [locale]: Optional locale (e.g., 'en_US'). Defaults to system locale.
String formatDate(DateTime? date, {String? pattern, String? locale}) {
  if (date == null) {
    return 'NA';
  }

  if (pattern != null) {
    return DateFormat(pattern, locale).format(date);
  }
  // Default format: "Jan 1, 2024"
  return DateFormat.yMMMd(locale).format(date);
}
