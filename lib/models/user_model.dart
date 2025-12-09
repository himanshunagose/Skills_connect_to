import 'package:hive/hive.dart';

part 'user_model.g.dart';

enum UserRole { user, worker }

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String phoneNumber;

  @HiveField(4)
  final String profileImage;

  @HiveField(5)
  String role; // "user" or "worker"

  @HiveField(6)
  final WorkerProfileModel? workerProfile;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.profileImage = '',
    required this.role,
    this.workerProfile,
  });
}

@HiveType(typeId: 1)
class WorkerProfileModel extends HiveObject {
  @HiveField(0)
  final String category;

  @HiveField(1)
  final List<String> skills;

  @HiveField(2)
  final double rating;

  @HiveField(3)
  final int reviewCount;

  @HiveField(4)
  final double hourlyRate;

  @HiveField(5)
  final String about;

  @HiveField(6)
  final List<String> portfolioImages;

  @HiveField(7)
  final int completedJobs;

  WorkerProfileModel({
    required this.category,
    required this.skills,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.hourlyRate,
    required this.about,
    this.portfolioImages = const [],
    this.completedJobs = 0,
  });
}
