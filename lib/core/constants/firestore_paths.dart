abstract final class FirestorePaths {
  // ─── Collections ──────────────────────────────────────────────────────────
  static const String users = 'users';

  // ─── Document paths ───────────────────────────────────────────────────────
  static String userDoc(String uid) => '$users/$uid';
}
