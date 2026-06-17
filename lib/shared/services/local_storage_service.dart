import 'dart:async';
import 'dart:convert';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';
import '../../features/auth/domain/models/user.dart';
import '../models/chats.dart';
import 'cache_service.dart';

class LocalStorageService {
  LocalStorageService._internal();

  static final LocalStorageService instance = LocalStorageService._internal();

  CacheService get _cache => GetIt.instance<CacheService>();

  final _chatStreamController = StreamController<List<ChatRoom>>.broadcast();

  // ─── User Session ─────────────────────────────────────────────────────────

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
        characterId: map['characterId'] as int?,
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
      'characterId': user.characterId,
    };
    _cache.saveUser(jsonEncode(map));
  }

  void clearUser() {
    _cache.clearUser();
  }

  String getOrCreateDeviceId() {
    final cached = _cache.getDeviceId();
    if (cached != null) return cached;
    final newId = const Uuid().v4();
    _cache.saveDeviceId(newId);
    return newId;
  }

  // ─── Reactive Chat Cache ──────────────────────────────────────────────────

  /// Stream of local chats, emitting the cached values immediately to any new
  /// listener, followed by any future updates.
  Stream<List<ChatRoom>> watchChats() async* {
    final initial = getChats();
    if (initial != null) {
      yield initial;
    }
    yield* _chatStreamController.stream;
  }

  List<ChatRoom>? getChats() {
    final raw = _cache.getChats();
    if (raw == null) return null;
    try {
      final List<dynamic> decoded = jsonDecode(raw);
      return decoded.map((m) => ChatRoom.fromMap(Map<String, dynamic>.from(m))).toList();
    } catch (_) {
      return null;
    }
  }

  void saveChats(List<ChatRoom> chats) {
    final raw = jsonEncode(chats.map((c) => c.toMap()).toList());
    _cache.saveChats(raw);
    _chatStreamController.add(chats);
  }
}
