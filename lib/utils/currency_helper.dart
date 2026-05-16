import 'package:intl/intl.dart';

/// Centralized utility function to format currency as Indian Rupees (INR).
/// This outputs formatting like: ₹29,999.00
String formatCurrency(double amount) {
  final format = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );
  return format.format(amount);
}
