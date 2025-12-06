import 'package:iptv_client/core/util/duration_parser_ext.dart';

/// Formats a duration as "mm:ss" or "hh:mm:ss" if hours exist.
String formatDuration(dynamic duration) {
  if (duration == null) {
    return 'NA';
  }

  if (duration is String) {
    duration = duration.toDuration();
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  final seconds = duration.inSeconds.remainder(60);

  if (hours > 0) {
    return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
  } else {
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }
}
