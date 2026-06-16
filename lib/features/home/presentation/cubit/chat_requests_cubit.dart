import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_requests_state.dart';
import 'home_cubit.dart';

class ChatRequestsCubit extends Cubit<ChatRequestsState> {
  ChatRequestsCubit() : super(const ChatRequestsState.initial()) {
    loadRequests();
  }

  void loadRequests() {
    emit(const ChatRequestsState.loading());
    
    // Simulate loading mock requests matching the design requirement
    final now = DateTime.now();
    final mockRequests = [
      ChatRequestModel(
        id: 'req_1',
        roomName: 'Weekend Plans 🏖️',
        senderName: 'Alexander',
        senderPhone: '+966 51 234 5678',
        status: ChatRequestStatus.pending,
        createdAt: now.subtract(const Duration(minutes: 10)),
      ),
      ChatRequestModel(
        id: 'req_2',
        roomName: 'Design Review 🎨',
        senderName: 'Ethan',
        senderPhone: '+966 52 234 5678',
        status: ChatRequestStatus.approved,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      ChatRequestModel(
        id: 'req_3',
        roomName: 'Team Sync 📋',
        senderName: 'Sofia',
        senderPhone: '+966 53 234 5678',
        status: ChatRequestStatus.rejected,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    ];

    emit(ChatRequestsState.loaded(
      requests: mockRequests,
      searchQuery: '',
      statusFilter: null,
    ));
  }

  void updateSearchQuery(String query) {
    final currentState = state;
    if (currentState is ChatRequestsLoaded) {
      emit(currentState.copyWith(searchQuery: query));
    }
  }

  void updateFilter(ChatRequestStatus? status) {
    final currentState = state;
    if (currentState is ChatRequestsLoaded) {
      emit(currentState.copyWith(statusFilter: status));
    }
  }

  void acceptRequest(String id, HomeCubit homeCubit) {
    final currentState = state;
    if (currentState is ChatRequestsLoaded) {
      final updated = currentState.requests.map((req) {
        if (req.id == id) {
          // Trigger the HomeCubit to add this newly accepted chat to messages screen
          homeCubit.addAcceptedRoom(
            roomName: req.roomName,
            senderName: req.senderName,
            senderPhone: req.senderPhone,
          );
          return req.copyWith(status: ChatRequestStatus.approved);
        }
        return req;
      }).toList();

      emit(currentState.copyWith(requests: updated));
    }
  }

  void rejectRequest(String id) {
    final currentState = state;
    if (currentState is ChatRequestsLoaded) {
      final updated = currentState.requests.map((req) {
        if (req.id == id) {
          return req.copyWith(status: ChatRequestStatus.rejected);
        }
        return req;
      }).toList();

      emit(currentState.copyWith(requests: updated));
    }
  }
}
