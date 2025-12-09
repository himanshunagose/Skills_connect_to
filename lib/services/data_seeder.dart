import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../models/job_model.dart';
import '../app/constants.dart';

class DataSeeder {
  static const _uuid = Uuid();
  static final _random = Random();

  static Future<void> seedIfEmpty() async {
    final jobBox = Hive.box<JobPostModel>(AppConstants.kJobsBox);
    if (jobBox.isNotEmpty) return;

    debugPrint('🌱 Seeding Database with dummy data...');

    // 1. Create Workers
    final userBox = Hive.box<UserModel>(AppConstants.kUserBox);
    final workers = _generateWorkers(50);
    await userBox.addAll(workers);

    // 2. Create Jobs
    final jobs = _generateJobs(200, workers);
    await jobBox.addAll(jobs);

    debugPrint(
        '✅ Seeding Complete: ${userBox.length} Users, ${jobBox.length} Jobs');
  }

  static List<UserModel> _generateWorkers(int count) {
    return List.generate(count, (index) {
      final isMale = _random.nextBool();
      return UserModel(
        id: _uuid.v4(),
        name: isMale ? 'John Doe $index' : 'Jane Doe $index',
        email: 'worker$index@skillconnect.com',
        phoneNumber: '+1555000$index',
        role: 'worker',
        profileImage: 'https://i.pravatar.cc/300?u=$index',
        workerProfile: WorkerProfileModel(
          category: _getRandomCategory(),
          skills: ['Fixing', 'Repairing', 'Consulting'],
          rating: 3.5 + _random.nextDouble() * 1.5,
          reviewCount: _random.nextInt(100),
          hourlyRate: 20 + _random.nextInt(80).toDouble(),
          about: 'Experienced professional with over 5 years of field work.',
          completedJobs: _random.nextInt(50),
        ),
      );
    });
  }

  static List<JobPostModel> _generateJobs(int count, List<UserModel> workers) {
    return List.generate(count, (index) {
      final worker = workers[_random.nextInt(workers.length)];
      return JobPostModel(
        id: _uuid.v4(),
        title: 'Need ${_getRandomCategory()} help for home',
        description:
            'Looking for a professional to help with some urgent repairs. Please bid only if you include materials.',
        budget: 50 + _random.nextInt(450).toDouble(),
        category: _getRandomCategory(),
        location: 'New York, NY',
        userId: 'user_$index', // Dummy user IDs
        postedAt: DateTime.now().subtract(Duration(days: _random.nextInt(30))),
        status: 'open',
        bids: List.generate(
            _random.nextInt(5),
            (i) => BidModel(
                  id: _uuid.v4(),
                  workerId: worker.id,
                  workerName: worker.name,
                  workerImage: worker.profileImage,
                  amount: 40 + _random.nextInt(100).toDouble(),
                  proposal: 'I can do this job perfectly. I have tools.',
                  timestamp: DateTime.now(),
                )),
      );
    });
  }

  static String _getRandomCategory() {
    const categories = [
      'Plumbing',
      'Electrical',
      'Carpentry',
      'Cleaning',
      'Painting',
      'Moving',
      'Gardening'
    ];
    return categories[_random.nextInt(categories.length)];
  }
}
