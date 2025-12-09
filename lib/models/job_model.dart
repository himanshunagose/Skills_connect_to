import 'package:hive/hive.dart';

part 'job_model.g.dart';

@HiveType(typeId: 2)
class JobPostModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final double budget;

  @HiveField(4)
  final String category;

  @HiveField(5)
  final String location;

  @HiveField(6)
  final String userId;

  @HiveField(7)
  final DateTime postedAt;

  @HiveField(8)
  String status; // "open", "in_progress", "completed", "cancelled"

  @HiveField(9)
  final List<String> images;

  @HiveField(10)
  List<BidModel> bids;

  @HiveField(11)
  List<CommentModel> comments;

  @HiveField(12)
  final bool isUrgent;

  JobPostModel({
    required this.id,
    required this.title,
    required this.description,
    required this.budget,
    required this.category,
    required this.location,
    required this.userId,
    required this.postedAt,
    this.status = 'open',
    this.images = const [],
    this.bids = const [],
    this.comments = const [],
    this.isUrgent = false,
  });
}

@HiveType(typeId: 3)
class BidModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String workerId;

  @HiveField(2)
  final String workerName;

  @HiveField(3)
  final String workerImage;

  @HiveField(4)
  final double amount;

  @HiveField(5)
  final String proposal;

  @HiveField(6)
  final DateTime timestamp;

  @HiveField(7)
  String status; // "pending", "accepted", "rejected"

  BidModel({
    required this.id,
    required this.workerId,
    required this.workerName,
    required this.workerImage,
    required this.amount,
    required this.proposal,
    required this.timestamp,
    this.status = 'pending',
  });
}

@HiveType(typeId: 4)
class CommentModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String userName;

  @HiveField(3)
  final String userImage;

  @HiveField(4)
  final String text;

  @HiveField(5)
  final DateTime timestamp;

  @HiveField(6)
  final List<CommentModel> replies;

  CommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.text,
    required this.timestamp,
    this.replies = const [],
  });
}
