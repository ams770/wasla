import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_requests_state.freezed.dart';

enum ChatRequestStatus { pending, approved, rejected }

class ChatRequestModel {
  final String id;
  final String roomName;
  final String senderName;
  final String senderPhone;
  final ChatRequestStatus status;
  final DateTime createdAt;

  ChatRequestModel({
    required this.id,
    required this.roomName,
    required this.senderName,
    required this.senderPhone,
    required this.status,
    required this.createdAt,
  });

  ChatRequestModel copyWith({
    String? id,
    String? roomName,
    String? senderName,
    String? senderPhone,
    ChatRequestStatus? status,
    DateTime? createdAt,
  }) {
    return ChatRequestModel(
      id: id ?? this.id,
      roomName: roomName ?? this.roomName,
      senderName: senderName ?? this.senderName,
      senderPhone: senderPhone ?? this.senderPhone,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

@freezed
class ChatRequestsState with _$ChatRequestsState {
  const factory ChatRequestsState.initial() = ChatRequestsInitial;
  
  const factory ChatRequestsState.loading() = ChatRequestsLoading;
  
  const factory ChatRequestsState.loaded({
    required List<ChatRequestModel> requests,
    required String searchQuery,
    required ChatRequestStatus? statusFilter, // null means 'All'
  }) = ChatRequestsLoaded;

  const factory ChatRequestsState.error({
    required String message,
  }) = ChatRequestsError;
}
