import 'package:stocka/core/constants/app_constants.dart';

/// Lightweight currency and quantity formatter with no external dependencies.
abstract final class CurrencyFormatter {
  static String format(
    double amount, {
    String symbol = AppConstants.defaultCurrencySymbol,
    int decimalDigits = 2,
  }) {
    final isNegative = amount < 0;
    final absolute = amount.abs();
    final fixed = absolute.toStringAsFixed(decimalDigits);
    final parts = fixed.split('.');
    final whole = parts[0];
    final grouped = _groupDigits(whole, useIndianGrouping: symbol == '₹');
    final fraction = decimalDigits > 0 ? '.${parts[1]}' : '';
    final sign = isNegative ? '-' : '';
    return '$sign$symbol$grouped$fraction';
  }

  static String formatCompact(
    double amount, {
    String symbol = AppConstants.defaultCurrencySymbol,
  }) {
    final abs = amount.abs();
    final sign = amount < 0 ? '-' : '';
    if (symbol == '₹') {
      if (abs >= 10000000) {
        return '$sign$symbol${(abs / 10000000).toStringAsFixed(2)}Cr';
      }
      if (abs >= 100000) {
        return '$sign$symbol${(abs / 100000).toStringAsFixed(2)}L';
      }
    } else {
      if (abs >= 1000000000) {
        return '$sign$symbol${(abs / 1000000000).toStringAsFixed(2)}B';
      }
      if (abs >= 1000000) {
        return '$sign$symbol${(abs / 1000000).toStringAsFixed(2)}M';
      }
    }
    if (abs >= 1000) {
      return '$sign$symbol${(abs / 1000).toStringAsFixed(1)}K';
    }
    return format(amount, symbol: symbol, decimalDigits: 0);
  }

  static String _groupDigits(String digits, {required bool useIndianGrouping}) {
    if (digits.length <= 3) return digits;

    if (useIndianGrouping) {
      final lastThree = digits.substring(digits.length - 3);
      var rest = digits.substring(0, digits.length - 3);
      final chunks = <String>[];
      while (rest.length > 2) {
        chunks.add(rest.substring(rest.length - 2));
        rest = rest.substring(0, rest.length - 2);
      }
      if (rest.isNotEmpty) {
        chunks.add(rest);
      }
      return '${chunks.reversed.join(',')},$lastThree';
    }

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
