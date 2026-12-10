/// Sayısal fiyatı API'deki biçimle aynı şekilde yazar: 2499 -> "$2,499".
String formatPrice(double value) {
  final String whole = value.round().toString();
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < whole.length; i++) {
    final int remaining = whole.length - i;
    if (i > 0 && remaining % 3 == 0) buffer.write(',');
    buffer.write(whole[i]);
  }
  return '\$$buffer';
}
