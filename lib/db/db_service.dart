import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/user_model.dart';
import '../models/job_model.dart';
import '../models/chat_model.dart';
import '../app/constants.dart';

class ValidateDb {
  static Future<void> init() async {
    // Initialize Hive
    await Hive.initFlutter();

    // Register Adapters
    _registerAdapters();

    // Open Boxes
    await Hive.openBox<UserModel>(AppConstants.kUserBox);
    await Hive.openBox<JobPostModel>(AppConstants.kJobsBox);
    await Hive.openBox<ChatConversationModel>(AppConstants.kChatsBox);
    await Hive.openBox<ChatMessageModel>(
        'messagesBox'); // Dynamic box names for chats usually, but simulated here
    await Hive.openBox<NotificationModel>('notificationsBox');
    await Hive.openBox(
        AppConstants.kAuthBox); // Generic box for auth tokens/session
  }

  static void _registerAdapters() {
    Hive.registerAdapter(UserModelAdapter());
    Hive.registerAdapter(WorkerProfileModelAdapter());
    Hive.registerAdapter(JobPostModelAdapter());
    Hive.registerAdapter(BidModelAdapter());
    Hive.registerAdapter(CommentModelAdapter());
    Hive.registerAdapter(ChatMessageModelAdapter());
    Hive.registerAdapter(ChatConversationModelAdapter());
    Hive.registerAdapter(NotificationModelAdapter());
  }

  static Future<void> clearAll() async {
    await Hive.deleteFromDisk();
  }
}
