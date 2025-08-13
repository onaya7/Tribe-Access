extension DateTimeExtension on DateTime {
  DateTime toToday() {
    return DateTime.now();
  }

  DateTime toTonight() {
    final d = this;
    return DateTime(d.year, d.month, d.day, 17, 59);
  }

  DateTime toThisWeekend() {
    final now = this;
    // Saturday is 6, Sunday is 7
    final delta = (DateTime.saturday - now.weekday) % 7;
    return now.add(Duration(days: delta));
  }

  DateTime toThisMonth() => DateTime(year, month); // first day of this month
  DateTime toEndDateOfThisYear() => DateTime(year, 12, 31, 23, 59, 59);

  DateTime toStartDateOfThisYear() {
    return DateTime(DateTime.now().year);
  }
}
