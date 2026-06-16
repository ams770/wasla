enum MessageStatus { pending, sent, delivered, seen }

enum MessageType { text, location, url, attachment }

enum AttachmentType { audio, image }

enum ChatStatus { pending, active, suspended }

enum ChatAccessType { public, password, phone }

class ChatAttachment {
  final String url;
  final String? localPath;
  final String chatId;
  final String messageId;
  final DateTime createdAt;
  final AttachmentType type;

  ChatAttachment({
    required this.url,
    required this.localPath,
    required this.chatId,
    required this.messageId,
    required this.createdAt,
    required this.type,
  });
}

class ChatMessage {
  final String id;
  final String text;
  final String senderId;
  final DateTime createdAt;
  final MessageStatus status;
  final MessageType type;
  final ChatAttachment? attachment;

  ChatMessage({
    required this.id,
    required this.text,
    required this.senderId,
    required this.createdAt,
    required this.status,
    required this.type,
    this.attachment,
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    String? senderId,
    DateTime? createdAt,
    MessageStatus? status,
    MessageType? type,
    ChatAttachment? attachment,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      senderId: senderId ?? this.senderId,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      type: type ?? this.type,
      attachment: attachment ?? this.attachment,
    );
  }
}

class ChatUser {
  final String id;
  final bool isTyping;

  ChatUser({required this.id, this.isTyping = false});
}

class ChatRoom {
  final String id;
  final String title;
  final String createdById;
  final ChatStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ChatUser> users;
  final ChatAccessType accessType;
  final String? password;
  final String? allowedPhoneNumber;

  ChatRoom({
    required this.id,
    required this.title,
    required this.createdById,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.users,
    required this.accessType,
    this.password,
    this.allowedPhoneNumber,
  });

  ChatRoom copyWith({
    String? id,
    String? title,
    String? createdById,
    ChatStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<ChatUser>? users,
    ChatAccessType? accessType,
    String? password,
    String? allowedPhoneNumber,
  }) {
    return ChatRoom(
      id: id ?? this.id,
      title: title ?? this.title,
      createdById: createdById ?? this.createdById,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      users: users ?? this.users,
      accessType: accessType ?? this.accessType,
      password: password ?? this.password,
      allowedPhoneNumber: allowedPhoneNumber ?? this.allowedPhoneNumber,
    );
  }
}