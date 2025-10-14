extension DoubleExtension on double {
  String toStringWithLeadingZero({int fractionDigits = 2}) {
    return toStringAsFixed(fractionDigits).padLeft(2 + fractionDigits + 1, '0');
  }

  /// Format a double as currency with dollar sign
  /// Example: 1000.5 becomes "\$1,000.50"
  String toCurrency({int fractionDigits = 2}) {
    final parts = toStringAsFixed(fractionDigits).split('.');
    final integerPart = parts[0].replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(1)},');
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
    return '\$$integerPart$decimalPart';
  }

  /// Format a double as currency with specified currency symbol
  /// Example: 1000.5.withSymbol('€') becomes "€1,000.50"
  String withSymbol(String symbol, {int fractionDigits = 2}) {
    final parts = toStringAsFixed(fractionDigits).split('.');
    final integerPart = parts[0].replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(1)},');
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
    return '$symbol$integerPart$decimalPart';
  }

  /// Format a double with commas for thousands
  /// Example: 1234567.89 becomes "1,234,567.89"
  String withCommas({int fractionDigits = 2}) {
    final parts = toStringAsFixed(fractionDigits).split('.');
    final integerPart = parts[0].replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match.group(1)},');
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
    return '$integerPart$decimalPart';
  }
}
