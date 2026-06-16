import 'dart:math';

abstract final class CryptoHelper {
  /// Generates a passcode of the format XYZ-123.
  static String generatePasscode() {
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const digits = '0123456789';
    final random = Random();

    final buffer = StringBuffer();
    for (var i = 0; i < 3; i++) {
      buffer.write(letters[random.nextInt(letters.length)]);
    }
    buffer.write('-');
    for (var i = 0; i < 3; i++) {
      buffer.write(digits[random.nextInt(digits.length)]);
    }
    return buffer.toString();
  }
}
