import 'package:hive/hive.dart';

part 'chat_model.g.dart';

@HiveType(typeId: 5)
class ChatMessageModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String senderId;

  @HiveField(2)
  final String text;

  @HiveField(3)
  final String type; // "text", "image", "audio"

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  bool isRead;

  ChatMessageModel({
    required this.id,
    required this.senderId,
    required this.text,
    required this.type,
    required this.timestamp,
    this.isRead = false,
  });
}

@HiveType(typeId: 6)
class ChatConversationModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final List<String> participantIds;

  @HiveField(2)
  final ChatMessageModel? lastMessage;

  @HiveField(3)
  final int unreadCount;

  @HiveField(4)
  final DateTime updatedAt;

  ChatConversationModel({
    required this.id,
    required this.participantIds,
    this.lastMessage,
    this.unreadCount = 0,
    required this.updatedAt,
  });
}

@HiveType(typeId: 7)
class NotificationModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String body;

  @HiveField(3)
  final String type; // "job_update", "new_bid", "chat", "system"

  @HiveField(4)
  final String relatedId; // JobId, ChatId etc.

  @HiveField(5)
  final DateTime timestamp;

  @HiveField(6)
  bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.relatedId,
    required this.timestamp,
    this.isRead = false,
  });
}
