import 'package:flutter_test/flutter_test.dart';
import 'package:stocka/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter', () {
    test('formats INR with Indian grouping', () {
      expect(CurrencyFormatter.format(125430.5, symbol: '₹'), '₹1,25,430.50');
      expect(
        CurrencyFormatter.format(950, symbol: '₹', decimalDigits: 0),
        '₹950',
      );
    });

    test('formats USD with Western grouping', () {
      expect(CurrencyFormatter.format(125430.5, symbol: r'$'), r'$125,430.50');
    });

    test('formats compact values cleanly', () {
      expect(CurrencyFormatter.formatCompact(150000, symbol: '₹'), '₹1.50L');
      expect(CurrencyFormatter.formatCompact(2500, symbol: r'$'), r'$2.5K');
      expect(CurrencyFormatter.formatCompact(420, symbol: '₹'), '₹420');
    });
  });
}
