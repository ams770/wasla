import '../../domain/models/chats.dart';
import '../../domain/models/users.dart';

/// Provides static demo data for the home screen preview.
///
/// Character IDs correspond to entries in `assets/lookup/lookup.json`.
/// When the real data layer is wired up, these helpers can be removed.
abstract final class HomeDemoData {
  // ─── Recent Chat Entries ───────────────────────────────────────────────────

  static List<RecentChatEntry> get recentChats {
    final now = DateTime.now();
    return [
      RecentChatEntry(
        roomName: 'Design Review 🎨',
        peer: AppUser(
          id: 'user_ethan',
          name: 'Ethan',
          profileUrl: '',
          characterId: 1,
        ),
        lastMessage: ChatMessage(
          id: 'msg_2',
          text: 'That sounds cool. What do you think?',
          senderId: 'user_ethan',
          createdAt: now.subtract(const Duration(minutes: 35)),
          status: MessageStatus.seen,
          type: MessageType.text,
        ),
        unreadCount: 3,
      ),
      RecentChatEntry(
        roomName: 'Weekend Plans 🏖️',
        peer: AppUser(
          id: 'user_alexander',
          name: 'Alexander',
          profileUrl: '',
          characterId: 4,
        ),
        lastMessage: ChatMessage(
          id: 'msg_1',
          text: "Hey, what's up?",
          senderId: 'user_alexander',
          createdAt: now.subtract(const Duration(minutes: 4)),
          status: MessageStatus.delivered,
          type: MessageType.text,
        ),
        unreadCount: 1,
      ),
      RecentChatEntry(
        roomName: 'Design Review 🎨',
        peer: AppUser(
          id: 'user_ethan',
          name: 'Ethan',
          profileUrl: '',
          characterId: 1,
        ),
        lastMessage: ChatMessage(
          id: 'msg_2',
          text: 'That sounds cool. What do you think?',
          senderId: 'user_ethan',
          createdAt: now.subtract(const Duration(minutes: 35)),
          status: MessageStatus.seen,
          type: MessageType.text,
        ),
        unreadCount: 3,
      ),
      RecentChatEntry(
        roomName: 'Project Alpha 🚀',
        peer: AppUser(
          id: 'user_harper',
          name: 'Harper',
          profileUrl: '',
          characterId: 3,
        ),
        lastMessage: ChatMessage(
          id: 'msg_3',
          text: 'I like to do a lot of different things.',
          senderId: 'user_harper',
          createdAt: now.subtract(const Duration(minutes: 39)),
          status: MessageStatus.delivered,
          type: MessageType.text,
        ),
        unreadCount: 5,
      ),
      RecentChatEntry(
        roomName: 'Team Sync 📋',
        peer: AppUser(
          id: 'user_sofia',
          name: 'Sofia',
          profileUrl: '',
          characterId: 2,
        ),
        lastMessage: ChatMessage(
          id: 'msg_4',
          text: 'Let me know when you are free!',
          senderId: 'user_sofia',
          createdAt: now.subtract(const Duration(hours: 3)),
          status: MessageStatus.sent,
          type: MessageType.text,
        ),
        unreadCount: 0,
      ),
      RecentChatEntry(
        roomName: 'Weekend Plans 🏖️',
        peer: AppUser(
          id: 'user_alexander',
          name: 'Alexander',
          profileUrl: '',
          characterId: 4,
        ),
        lastMessage: ChatMessage(
          id: 'msg_1',
          text: "Hey, what's up?",
          senderId: 'user_alexander',
          createdAt: now.subtract(const Duration(minutes: 4)),
          status: MessageStatus.delivered,
          type: MessageType.text,
        ),
        unreadCount: 1,
      ),
      RecentChatEntry(
        roomName: 'Design Review 🎨',
        peer: AppUser(
          id: 'user_ethan',
          name: 'Ethan',
          profileUrl: '',
          characterId: 1,
        ),
        lastMessage: ChatMessage(
          id: 'msg_2',
          text: 'That sounds cool. What do you think?',
          senderId: 'user_ethan',
          createdAt: now.subtract(const Duration(minutes: 35)),
          status: MessageStatus.seen,
          type: MessageType.text,
        ),
        unreadCount: 3,
      ),
      RecentChatEntry(
        roomName: 'Project Alpha 🚀',
        peer: AppUser(
          id: 'user_harper',
          name: 'Harper',
          profileUrl: '',
          characterId: 3,
        ),
        lastMessage: ChatMessage(
          id: 'msg_3',
          text: 'I like to do a lot of different things.',
          senderId: 'user_harper',
          createdAt: now.subtract(const Duration(minutes: 39)),
          status: MessageStatus.delivered,
          type: MessageType.text,
        ),
        unreadCount: 5,
      ),
      RecentChatEntry(
        roomName: 'Team Sync 📋',
        peer: AppUser(
          id: 'user_sofia',
          name: 'Sofia',
          profileUrl: '',
          characterId: 2,
        ),
        lastMessage: ChatMessage(
          id: 'msg_4',
          text: 'Let me know when you are free!',
          senderId: 'user_sofia',
          createdAt: now.subtract(const Duration(hours: 3)),
          status: MessageStatus.sent,
          type: MessageType.text,
        ),
        unreadCount: 0,
      ),
    ];
  }
}

/// A lightweight view-model pairing a room name, a [AppUser] peer (for avatar),
/// their last message, and unread count for display in the Recents list.
class RecentChatEntry {
  const RecentChatEntry({
    required this.roomName,
    required this.peer,
    required this.lastMessage,
    required this.unreadCount,
  });

  /// The human-readable name of the chat room.
  final String roomName;

  /// The other participant — used only for character avatar resolution.
  final AppUser peer;

  final ChatMessage lastMessage;
  final int unreadCount;

  /// When true the tile renders with a primary-colour border (selected state).
}
