import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/job_model.dart';
import '../app/constants.dart';

class JobProvider extends ChangeNotifier {
  Box<JobPostModel>? _jobBox;

  List<JobPostModel> _jobs = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<JobPostModel> get jobs => _filterJobs();
  bool get isLoading => _isLoading;

  JobProvider() {
    _init();
  }

  Future<void> _init() async {
    _jobBox = Hive.box<JobPostModel>(AppConstants.kJobsBox);
    _loadJobs();
  }

  void _loadJobs() {
    _jobs = _jobBox?.values.toList() ?? [];
    notifyListeners();
  }

  List<JobPostModel> _filterJobs() {
    List<JobPostModel> filtered = _jobs;
    if (_selectedCategory != 'All') {
      filtered =
          filtered.where((j) => j.category == _selectedCategory).toList();
    }
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((j) =>
              j.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              j.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    // Sort by date descending
    filtered.sort((a, b) => b.postedAt.compareTo(a.postedAt));
    return filtered;
  }

  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<void> addJob(JobPostModel job) async {
    await _jobBox?.put(job.id, job);
    _loadJobs();
  }

  Future<void> deleteJob(String id) async {
    await _jobBox?.delete(id);
    _loadJobs();
  }
}
