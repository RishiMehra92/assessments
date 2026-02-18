import 'package:intl/intl.dart';

class PriceFormatter {
  PriceFormatter._();

  static final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹ ',
    decimalDigits: 2,
  );

  static String format(double value) {
    return _currency.format(value);
  }

  static String formatPercentage(double value) {
    final sign = value >= 0 ? '+' : '';
    return '$sign${value.toStringAsFixed(2)}%';
  }
}
