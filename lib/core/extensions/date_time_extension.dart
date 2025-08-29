extension DateTimeExtension on DateTime {
  ({DateTime start, DateTime end}) toToday() {
    final today = DateTime.now();
    return (
      start: DateTime(today.year, today.month, today.day),
      end: DateTime(today.year, today.month, today.day, 23, 59, 59),
    );
  }

  ({DateTime start, DateTime end}) toTonight() {
    final d = this;
    final tonight = DateTime(d.year, d.month, d.day, 17, 59);
    return (start: tonight, end: DateTime(d.year, d.month, d.day, 23, 59, 59));
  }

  ({DateTime start, DateTime end}) toThisWeekend() {
    final now = this;
    // Saturday is 6, Sunday is 7
    final delta = (DateTime.saturday - now.weekday) % 7;
    final saturday = now.add(Duration(days: delta));
    final sunday = saturday.add(const Duration(days: 1));
    return (
      start: DateTime(saturday.year, saturday.month, saturday.day),
      end: DateTime(sunday.year, sunday.month, sunday.day, 23, 59, 59),
    );
  }

  ({DateTime start, DateTime end}) toThisMonth() {
    final firstDay = DateTime(year, month); // first day of this month
    final lastDay = DateTime(
      year,
      month + 1,
      0,
      23,
      59,
      59,
    ); // last day of this month
    return (start: firstDay, end: lastDay);
  }

  DateTime toEndDateOfThisYear() => DateTime(year, 12, 31, 23, 59, 59);

  DateTime toStartDateOfThisYear() {
    return DateTime(DateTime.now().year);
  }
}
