import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_paths.dart';
import '../../domain/models/user.dart';

/// Handles all Firestore operations for the [AppUser] entity.
///
/// - Uses the Firebase Auth UID as the Firestore document ID in the
///   [FirestorePaths.users] collection.
/// - Registered as a [LazySingleton] in [setupLocator].
class UserRepository {
  UserRepository([this._firestore]);

  final FirebaseFirestore? _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore!.collection(FirestorePaths.users);

  // ─── Registration check ───────────────────────────────────────────────────

  /// Returns `true` if a Firestore document exists for [uid].
  ///
  /// Called immediately after OTP verification to decide whether to show the
  /// profile-setup step or navigate directly to home.
  Future<bool> isUserRegistered(String uid) async {
    final doc = await _users.doc(uid).get();
    return doc.exists;
  }

  // ─── Fetch ────────────────────────────────────────────────────────────────

  /// Fetches the full [AppUser] from Firestore for [uid].
  ///
  /// Throws a [StateError] if the document does not exist.
  Future<AppUser> fetchUser(String uid) async {
    final doc = await _users.doc(uid).get();
    final data = doc.data();
    if (data == null) {
      throw StateError('User document not found for uid: $uid');
    }
    return AppUser(
      id: uid,
      phoneNumber: (data['phoneNumber'] as String?) ?? '',
      displayName: (data['name'] as String?) ?? '',
      photoUrl: (data['profileUrl'] as String?) ?? '',
      isRegistered: true,
      characterId: (data['characterId'] as int?) ?? 1,
    );
  }

  // ─── Create ───────────────────────────────────────────────────────────────

  /// Writes a new user document to Firestore.
  ///
  /// The document ID is [user.id], which equals the Firebase Auth UID.
  /// [FieldValue.serverTimestamp()] is used for [createdAt] so the value is
  /// authoritative regardless of device clock skew.
  Future<void> createUser(AppUser user) async {
    await _users.doc(user.id).set({
      'phoneNumber': user.phoneNumber,
      'name': user.displayName,
      'profileUrl': user.photoUrl,
      'characterId': user.characterId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
