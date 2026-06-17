import '../../../../shared/models/chats.dart';
import '../../presentation/cubit/chat_requests_state.dart';

abstract interface class ChatRepository {
  /// Stream of active chat rooms the user belongs to (Single Source of Truth from Local DB)
  Stream<List<ChatRoom>> getChatRooms();

  /// Stream of incoming requests matching the user's phone number
  Stream<List<ChatRequestModel>> getIncomingRequests(String phoneNumber);

  /// Triggers a Callable Cloud Function to create a chat room
  Future<String> createChatRoom({
    required String title,
    required ChatAccessType accessType,
    String? password,
    List<String>? allowedPhoneNumbers,
  });

  /// Accepts a chat request
  Future<void> acceptRequest(String requestId);

  /// Rejects a chat request
  Future<void> rejectRequest(String requestId);

  /// Disposes of active remote listeners
  void dispose();
}
