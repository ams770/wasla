abstract final class DateFormatter {
  /// Calculates the number of days remaining in the 90-day lock period from [date].
  /// Returns 0 if the 90-day lock period has expired.
  static int daysRemaining(DateTime date) {
    final difference = DateTime.now().difference(date);
    final remaining = 90 - difference.inDays;
    return remaining < 0 ? 0 : remaining;
  }

  /// Checks if the lock is still active (remaining days > 0).
  static bool isLocked(DateTime date) {
    return daysRemaining(date) > 0;
  }
}
