import 'dart:convert';
import 'package:get_it/get_it.dart';
import '../../features/auth/domain/models/user.dart';
import 'cache_service.dart';

class LocalStorageService {
  LocalStorageService._internal();

  static final LocalStorageService instance = LocalStorageService._internal();

  CacheService get _cache => GetIt.instance<CacheService>();

  AppUser? get currentUser {
    final raw = _cache.getUser();
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return AppUser(
        id: map['id'] as String,
        phoneNumber: map['phoneNumber'] as String,
        displayName: map['displayName'] as String,
        photoUrl: map['photoUrl'] as String,
        isRegistered: map['isRegistered'] as bool,
      );
    } catch (_) {
      return null;
    }
  }

  void saveUser(AppUser user) {
    final map = {
      'id': user.id,
      'phoneNumber': user.phoneNumber,
      'displayName': user.displayName,
      'photoUrl': user.photoUrl,
      'isRegistered': user.isRegistered,
    };
    _cache.saveUser(jsonEncode(map));
  }

  void clearUser() {
    _cache.clearUser();
  }
}
