import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../shared/services/character_lookup_service.dart';
import '../../domain/helpers/home_demo_data.dart';
import '../../domain/models/chats.dart';
import '../../domain/models/users.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState.initial()) {
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    emit(const HomeState.loading());
    try {
      // Warm up the character lookup service cache
      await CharacterLookupService.instance.loadCharacters();
      
      // Fetch the initial/cached recent chats list
      final recentChats = HomeDemoData.recentChats;
      emit(HomeState.loaded(recentChats: recentChats));
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  void createRoom({
    required String title,
    required String? allowedPhoneNumber,
    required bool requirePassword,
    required String? password,
    required String roomId,
  }) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      final now = DateTime.now();
      
      // Create a mock RecentChatEntry representing the new room
      final newEntry = RecentChatEntry(
        roomName: title,
        peer: AppUser(
          id: 'user_$roomId',
          name: allowedPhoneNumber ?? 'Guest',
          profileUrl: '',
          characterId: null, // Renders the initials fallback avatar
        ),
        lastMessage: ChatMessage(
          id: 'msg_$roomId',
          text: requirePassword 
              ? 'Room created with password' 
              : 'Room created. Invite link sent.',
          senderId: 'current_user',
          createdAt: now,
          status: MessageStatus.pending,
          type: MessageType.text,
        ),
        unreadCount: 0,
      );

      final updatedChats = [newEntry, ...currentState.recentChats];
      emit(HomeState.loaded(recentChats: updatedChats));
    }
  }

  void addAcceptedRoom({
    required String roomName,
    required String senderName,
    required String senderPhone,
  }) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      final now = DateTime.now();

      final newEntry = RecentChatEntry(
        roomName: roomName,
        peer: AppUser(
          id: 'user_${roomName.hashCode}',
          name: senderName,
          profileUrl: '',
          characterId: null,
        ),
        lastMessage: ChatMessage(
          id: 'msg_${roomName.hashCode}',
          text: 'Request accepted. Start messaging!',
          senderId: 'system',
          createdAt: now,
          status: MessageStatus.delivered,
          type: MessageType.text,
        ),
        unreadCount: 0,
      );

      final updatedChats = [newEntry, ...currentState.recentChats];
      emit(HomeState.loaded(recentChats: updatedChats));
    }
  }
}
