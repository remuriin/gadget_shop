const String currencySymbol = '\$';

String formatPrice(double price) {
  String number = price.toStringAsFixed(2);
  return currencySymbol + number;
}