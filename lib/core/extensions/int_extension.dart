import 'package:intl/intl.dart';

extension IntExtension on int {
  String toStringWithLeadingZero() {
    return toString().padLeft(2, '0');
  }

  /// Format an integer as currency with dollar sign
  /// Example: 1000 becomes "$1,000"
  String toCurrency({bool showDecimals = false}) {
    // Convert to string and add commas for thousands
    final formattedAmount = toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1)},',
    );

    // Add dollar sign and decimal places if requested
    if (showDecimals) {
      return '\$$formattedAmount.00';
    } else {
      return '\$$formattedAmount';
    }
  }

  /// Format an integer as currency with specified currency symbol
  /// Example: 1000.withSymbol('€') becomes "€1,000"
  String withSymbol(String symbol, {bool showDecimals = false}) {
    final formattedAmount = toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1)},',
    );

    if (showDecimals) {
      return '$symbol$formattedAmount.00';
    } else {
      return '$symbol$formattedAmount';
    }
  }

  /// Format an integer with commas for thousands
  /// Example: 1234567 becomes "1,234,567"
  String get withCommas {
    return toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(1)},');
  }

  /// Convert Unix timestamp (seconds) to DateTime
  DateTime toDateTime() {
    return DateTime.fromMillisecondsSinceEpoch(this * 1000);
  }

  /// Convert Unix timestamp to formatted date string
  /// Example: 1751414400 becomes "Jan 1, 2025"
  String toFormattedDate({String format = 'MMM d, y'}) {
    final dateTime = toDateTime();
    return DateFormat(format).format(dateTime);
  }

  /// Convert Unix timestamp to formatted date and time
  /// Example: 1751414400 becomes "Jan 1, 2025 - 2:00 PM"
  String toFormattedDateTime({String format = 'MMM d, y - h:mm a'}) {
    final dateTime = toDateTime();
    return DateFormat(format).format(dateTime);
  }
}


