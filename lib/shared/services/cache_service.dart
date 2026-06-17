import 'package:shared_preferences/shared_preferences.dart';

abstract class CacheService {
  Future<void> init();
  Future<void> saveThemeMode(String themeMode);
  String? getThemeMode();
  Future<void> saveUser(String userJson);
  String? getUser();
  Future<void> clearUser();
  Future<void> saveChats(String chatsJson);
  String? getChats();
  Future<void> saveDeviceId(String deviceId);
  String? getDeviceId();
}

class SharedPreferencesCacheService implements CacheService {
  late final SharedPreferences _prefs;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  @override
  Future<void> saveThemeMode(String themeMode) async {
    await _prefs.setString('theme_mode', themeMode);
  }

  @override
  String? getThemeMode() {
    return _prefs.getString('theme_mode');
  }

  @override
  Future<void> saveUser(String userJson) async {
    await _prefs.setString('current_user', userJson);
  }

  @override
  String? getUser() {
    return _prefs.getString('current_user');
  }

  @override
  Future<void> clearUser() async {
    await _prefs.remove('current_user');
  }

  @override
  Future<void> saveChats(String chatsJson) async {
    await _prefs.setString('cached_chats', chatsJson);
  }

  @override
  String? getChats() {
    return _prefs.getString('cached_chats');
  }

  @override
  Future<void> saveDeviceId(String deviceId) async {
    await _prefs.setString('device_id', deviceId);
  }

  @override
  String? getDeviceId() {
    return _prefs.getString('device_id');
  }
}
