import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import '../../../../shared/models/chats.dart';
import '../../../../shared/services/local_storage_service.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../presentation/cubit/chat_requests_state.dart';

class FirestoreChatRepository implements ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseFunctions _functions = FirebaseFunctions.instance;
  final LocalStorageService _localStorage = LocalStorageService.instance;

  StreamSubscription<QuerySnapshot>? _roomsSubscription;

  FirestoreChatRepository() {
    if (kDebugMode) {
      try {
        _functions.useFunctionsEmulator('localhost', 5001);
      } catch (e) {
        // Safe catch in case it is already configured
      }
    }
  }

  @override
  Stream<List<ChatRoom>> getChatRooms() {
    // 1. Start background remote synchronization into Local Storage
    _startRemoteRoomsSync();

    // 2. Return local storage stream (Single Source of Truth)
    return _localStorage.watchChats();
  }

  void _startRemoteRoomsSync() {
    final uid = _localStorage.currentUser?.id;
    if (uid == null || _roomsSubscription != null) return;

    // Query active chats where the current user is listed in members
    _roomsSubscription = _firestore
        .collection('chats')
        .where('members.$uid.id', isEqualTo: uid)
        .where('status', isEqualTo: 'active')
        .snapshots()
        .listen(
      (snapshot) {
        final rooms = snapshot.docs.map((doc) {
          return ChatRoom.fromFirestore(doc.data());
        }).toList();

        // Write Firestore updates directly to Local DB
        _localStorage.saveChats(rooms);
      },
      onError: (error) {
        // Silent error logging
      },
    );
  }

  @override
  Stream<List<ChatRequestModel>> getIncomingRequests(String phoneNumber) {
    // Queries all chat requests targeting the user's phone number
    return _firestore
        .collection('chat_requests')
        .where('targetPhone', isEqualTo: phoneNumber)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        
        DateTime createdUtc;
        final createdVal = data['createdAt'];
        if (createdVal is Timestamp) {
          createdUtc = createdVal.toDate().toUtc();
        } else if (createdVal is String) {
          createdUtc = DateTime.parse(createdVal).toUtc();
        } else {
          createdUtc = DateTime.now().toUtc();
        }

        return ChatRequestModel(
          id: doc.id,
          roomName: data['roomName'] as String? ?? '',
          senderName: data['senderName'] as String? ?? '',
          senderPhone: data['senderPhone'] as String? ?? '',
          status: ChatRequestStatus.values.byName(data['status'] as String? ?? 'pending'),
          createdAt: createdUtc,
        );
      }).toList();
    });
  }

  @override
  Future<String> createChatRoom({
    required String title,
    required ChatAccessType accessType,
    String? password,
    List<String>? allowedPhoneNumbers,
  }) async {
    // Invoke createChatRoom Callable Cloud Function
    final callable = _functions.httpsCallable('createChatRoom');
    final result = await callable.call({
      'title': title,
      'accessType': accessType.name,
      'password': password,
      'allowedPhoneNumbers': allowedPhoneNumbers ?? [],
    });

    final roomId = result.data['roomId'] as String? ?? '';
    return roomId;
  }

  @override
  Future<void> acceptRequest(String requestId) async {
    // Invoke acceptChatRequest Cloud Function to perform the request acceptance
    // and room joining inside a secure database transaction.
    final callable = _functions.httpsCallable('acceptChatRequest');
    await callable.call({
      'requestId': requestId,
    });
  }

  @override
  Future<void> rejectRequest(String requestId) async {
    // Simply update request status to 'rejected' in Firestore.
    // The recipient is allowed to update the status field by security rules.
    await _firestore
        .collection('chat_requests')
        .doc(requestId)
        .update({'status': 'rejected'});
  }

  @override
  void dispose() {
    _roomsSubscription?.cancel();
    _roomsSubscription = null;
  }
}
