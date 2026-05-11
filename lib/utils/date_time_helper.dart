class DateTimeHelper {
  static Duration getDurationUntilNext11AM() {
    final now = DateTime.now();
    DateTime targetTime = DateTime(now.year, now.month, now.day, 11, 0, 0);

    if (now.isAfter(targetTime)) {
      targetTime = targetTime.add(const Duration(days: 1));
    }

    return targetTime.difference(now);
  }
}
