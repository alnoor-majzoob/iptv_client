extension StringDurationExtension on String {
  Duration toDuration() {
    final parts = split(':');

    try {
      if (parts.length == 3) {
        // Format is "HH:MM:SS"
        return Duration(
          hours: int.parse(parts[0]),
          minutes: int.parse(parts[1]),
          seconds: int.parse(
            parts[2].split('.')[0],
          ), // Handles milliseconds if present
        );
      } else if (parts.length == 2) {
        // Format is "MM:SS"
        return Duration(
          minutes: int.parse(parts[0]),
          seconds: int.parse(parts[1].split('.')[0]),
        );
      }
    } catch (e) {
      // Return zero duration if parsing fails
      print('Error parsing duration: $e');
    }
    return Duration.zero;
  }
}
