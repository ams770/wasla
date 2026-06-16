import 'dart:math';

/// Generates cryptographically random, human-readable passwords.
///
/// Excludes visually ambiguous characters (0/O, 1/I/l) to improve
/// readability when sharing the code verbally or via screenshot.
abstract final class PasswordGenerator {
  static const _chars =
      'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789';

  static final _rng = Random.secure();

  /// Returns a random alphanumeric string of [length] characters.
  static String generate({required int length}) {
    return List.generate(length, (_) => _chars[_rng.nextInt(_chars.length)])
        .join();
  }
}
