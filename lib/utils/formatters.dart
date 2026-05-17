import 'package:intl/intl.dart';

abstract final class Formatters {
  static final _currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final _date = DateFormat('MMM d, yyyy');
  static final _time = DateFormat('h:mm a');

  static String currency(double value) => _currency.format(value);

  static String date(DateTime date) => _date.format(date);

  static String time(DateTime date) => _time.format(date);

  static String distance(double km) {
    if (km < 1) return '${(km * 1000).round()} m';
    return '${km.toStringAsFixed(1)} km';
  }

  static String discount(int percent) => '-$percent%';
}
