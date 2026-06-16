import 'package:uuid/uuid.dart';

abstract final class UuidGenerator {
  /// Generates a standard v4 UUID string.
  static String generate() {
    return const Uuid().v4();
  }
}
