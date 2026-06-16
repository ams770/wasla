import '../../features/auth/domain/models/user.dart';

class LocalStorageService {
  LocalStorageService._internal();

  static final LocalStorageService instance = LocalStorageService._internal();

  AppUser? _currentUser;
  

  AppUser? get currentUser => _currentUser;

  void saveUser(AppUser user) {
    _currentUser = user;
  }

  void clearUser() {
    _currentUser = null;
  }

}
