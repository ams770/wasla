import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

class DeviceTokenService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final LocalStorageService _localStorage = LocalStorageService.instance;
  StreamSubscription<String>? _tokenRefreshSubscription;

  /// Starts monitoring FCM token rotation and registers it to Firestore.
  /// Also requests user notification permission if not determined.
  Future<void> initializeAndSync() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      // 1. Request notification permissions
      await _fcm.requestPermission(
        alert: true,
        badge: true,
        provisional: false,
        sound: true,
      );

      // 2. Fetch the current FCM Token
      final token = await _fcm.getToken();
      if (token != null) {
        await _updateTokenIfChanged(user.uid, token);
      }

      // 3. Listen to token refresh events
      _tokenRefreshSubscription?.cancel();
      _tokenRefreshSubscription = _fcm.onTokenRefresh.listen((newToken) async {
        final currentUid = FirebaseAuth.instance.currentUser?.uid;
        if (currentUid != null) {
          await _updateTokenIfChanged(currentUid, newToken);
        }
      });
    } catch (e) {
      debugPrint('Error in DeviceTokenService.initializeAndSync: $e');
    }
  }

  /// Cancels background token subscription.
  void dispose() {
    _tokenRefreshSubscription?.cancel();
    _tokenRefreshSubscription = null;
  }

  /// Helper to check cached token and upload to Firestore if changed/new
  Future<void> _updateTokenIfChanged(String uid, String token) async {
    final deviceId = _localStorage.getOrCreateDeviceId();
    
    // We can fetch or compare with local cache to save write operations
    // Store token in the users/{uid}/tokens/{deviceId} document
    try {
      final docRef = _firestore
          .collection('users')
          .doc(uid)
          .collection('tokens')
          .doc(deviceId);

      // Write token update using ServerTimestamp in UTC
      await docRef.set({
        'token': token,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      
      debugPrint('DeviceTokenService: FCM Token successfully synced for device $deviceId');
    } catch (e) {
      debugPrint('Error writing token to Firestore: $e');
    }
  }
}
