import 'package:cloud_firestore/cloud_firestore.dart';
import '../../features/auth/domain/models/user.dart';

enum MessageStatus { pending, sent, delivered, seen }

enum MessageType { text, location, url, attachment }

enum AttachmentType { audio, image }

enum ChatStatus { active, suspended, deleted }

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
    this.localPath,
    required this.chatId,
    required this.messageId,
    required this.createdAt,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'localPath': localPath,
      'chatId': chatId,
      'messageId': messageId,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'type': type.name,
    };
  }

  factory ChatAttachment.fromMap(Map<String, dynamic> map) {
    return ChatAttachment(
      url: map['url'] as String? ?? '',
      localPath: map['localPath'] as String?,
      chatId: map['chatId'] as String? ?? '',
      messageId: map['messageId'] as String? ?? '',
      createdAt: DateTime.parse(map['createdAt'] as String).toUtc(),
      type: AttachmentType.values.byName(map['type'] as String? ?? 'image'),
    );
  }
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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'senderId': senderId,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'status': status.name,
      'type': type.name,
      'attachment': attachment?.toMap(),
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String? ?? '',
      text: map['text'] as String? ?? '',
      senderId: map['senderId'] as String? ?? '',
      createdAt: DateTime.parse(map['createdAt'] as String).toUtc(),
      status: MessageStatus.values.byName(map['status'] as String? ?? 'pending'),
      type: MessageType.values.byName(map['type'] as String? ?? 'text'),
      attachment: map['attachment'] != null
          ? ChatAttachment.fromMap(map['attachment'] as Map<String, dynamic>)
          : null,
    );
  }

  factory ChatMessage.fromFirestore(Map<String, dynamic> map) {
    DateTime utcTime;
    final createdVal = map['createdAt'];
    if (createdVal is Timestamp) {
      utcTime = createdVal.toDate().toUtc();
    } else if (createdVal is String) {
      utcTime = DateTime.parse(createdVal).toUtc();
    } else {
      utcTime = DateTime.now().toUtc();
    }

    return ChatMessage(
      id: map['id'] as String? ?? '',
      text: map['text'] as String? ?? '',
      senderId: map['senderId'] as String? ?? '',
      createdAt: utcTime,
      status: MessageStatus.values.byName(map['status'] as String? ?? 'pending'),
      type: MessageType.values.byName(map['type'] as String? ?? 'text'),
      attachment: map['attachment'] != null
          ? ChatAttachment.fromMap(map['attachment'] as Map<String, dynamic>)
          : null,
    );
  }
}

class ChatMember {
  final String id;
  final String name;
  final String profileUrl;
  final int? characterId;
  final bool isTyping;

  ChatMember({
    required this.id,
    required this.name,
    required this.profileUrl,
    this.characterId,
    this.isTyping = false,
  });

  ChatMember copyWith({
    String? id,
    String? name,
    String? profileUrl,
    int? characterId,
    bool? isTyping,
  }) {
    return ChatMember(
      id: id ?? this.id,
      name: name ?? this.name,
      profileUrl: profileUrl ?? this.profileUrl,
      characterId: characterId ?? this.characterId,
      isTyping: isTyping ?? this.isTyping,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'profileUrl': profileUrl,
      'characterId': characterId,
      'isTyping': isTyping,
    };
  }

  factory ChatMember.fromMap(Map<String, dynamic> map) {
    return ChatMember(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      profileUrl: map['profileUrl'] as String? ?? '',
      characterId: map['characterId'] as int?,
      isTyping: map['isTyping'] as bool? ?? false,
    );
  }
}

class ChatRoom {
  final String id;
  final String title;
  final String createdById;
  final ChatStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, ChatMember> members;
  final ChatAccessType accessType;
  final String? password;
  final List<String> allowedPhoneNumbers;
  final ChatMessage? lastMessage;

  ChatRoom({
    required this.id,
    required this.title,
    required this.createdById,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.members,
    required this.accessType,
    this.password,
    required this.allowedPhoneNumbers,
    this.lastMessage,
  });

  ChatRoom copyWith({
    String? id,
    String? title,
    String? createdById,
    ChatStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, ChatMember>? members,
    ChatAccessType? accessType,
    String? password,
    List<String>? allowedPhoneNumbers,
    ChatMessage? lastMessage,
  }) {
    return ChatRoom(
      id: id ?? this.id,
      title: title ?? this.title,
      createdById: createdById ?? this.createdById,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      members: members ?? this.members,
      accessType: accessType ?? this.accessType,
      password: password ?? this.password,
      allowedPhoneNumbers: allowedPhoneNumbers ?? this.allowedPhoneNumbers,
      lastMessage: lastMessage ?? this.lastMessage,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'createdById': createdById,
      'status': status.name,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
      'members': members.map((k, v) => MapEntry(k, v.toMap())),
      'accessType': accessType.name,
      'password': password,
      'allowedPhoneNumbers': allowedPhoneNumbers,
      'lastMessage': lastMessage?.toMap(),
    };
  }

  factory ChatRoom.fromMap(Map<String, dynamic> map) {
    return ChatRoom(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      createdById: map['createdById'] as String? ?? '',
      status: ChatStatus.values.byName(map['status'] as String? ?? 'active'),
      createdAt: DateTime.parse(map['createdAt'] as String).toUtc(),
      updatedAt: DateTime.parse(map['updatedAt'] as String).toUtc(),
      members: (map['members'] as Map<String, dynamic>?)?.map(
            (k, v) => MapEntry(k, ChatMember.fromMap(v as Map<String, dynamic>)),
          ) ??
          {},
      accessType: ChatAccessType.values.byName(map['accessType'] as String? ?? 'public'),
      password: map['password'] as String?,
      allowedPhoneNumbers: List<String>.from(map['allowedPhoneNumbers'] as List? ?? []),
      lastMessage: map['lastMessage'] != null
          ? ChatMessage.fromMap(Map<String, dynamic>.from(map['lastMessage'] as Map))
          : null,
    );
  }

  factory ChatRoom.fromFirestore(Map<String, dynamic> map) {
    DateTime createdUtc;
    final createdVal = map['createdAt'];
    if (createdVal is Timestamp) {
      createdUtc = createdVal.toDate().toUtc();
    } else if (createdVal is String) {
      createdUtc = DateTime.parse(createdVal).toUtc();
    } else {
      createdUtc = DateTime.now().toUtc();
    }

    DateTime updatedUtc;
    final updatedVal = map['updatedAt'];
    if (updatedVal is Timestamp) {
      updatedUtc = updatedVal.toDate().toUtc();
    } else if (updatedVal is String) {
      updatedUtc = DateTime.parse(updatedVal).toUtc();
    } else {
      updatedUtc = DateTime.now().toUtc();
    }

    return ChatRoom(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      createdById: map['createdById'] as String? ?? '',
      status: ChatStatus.values.byName(map['status'] as String? ?? 'active'),
      createdAt: createdUtc,
      updatedAt: updatedUtc,
      members: (map['members'] as Map<String, dynamic>?)?.map(
            (k, v) => MapEntry(k, ChatMember.fromMap(Map<String, dynamic>.from(v as Map))),
          ) ??
          {},
      accessType: ChatAccessType.values.byName(map['accessType'] as String? ?? 'public'),
      password: map['password'] as String?,
      allowedPhoneNumbers: List<String>.from(map['allowedPhoneNumbers'] as List? ?? []),
      lastMessage: map['lastMessage'] != null
          ? ChatMessage.fromFirestore(Map<String, dynamic>.from(map['lastMessage'] as Map))
          : null,
    );
  }
}

class RecentChatEntry {
  const RecentChatEntry({
    required this.roomName,
    required this.peer,
    required this.lastMessage,
    required this.unreadCount,
  });

  final String roomName;
  final AppUser peer;
  final ChatMessage lastMessage;
  final int unreadCount;
}
