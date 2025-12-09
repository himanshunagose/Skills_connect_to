import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../app/constants.dart';

class AuthProvider extends ChangeNotifier {
  Box<UserModel>? _userBox;
  Box? _authBox;

  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;

  AuthProvider() {
    _init();
  }

  Future<void> _init() async {
    _userBox = Hive.box<UserModel>(AppConstants.kUserBox);
    _authBox = Hive.box(AppConstants.kAuthBox);

    final currentUserId = _authBox?.get('current_user_id');
    if (currentUserId != null) {
      _currentUser = _userBox?.get(currentUserId);
      notifyListeners();
    }
  }

  Future<bool> login(String identifier, String password) async {
    // Dummy login: accept any input if not empty
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2)); // Sim latency

    // Find any user or create one if none exists (for dev speed)
    if (_userBox!.values.isEmpty) {
      // Should not happen if seeded, but handle it
      final newUser = UserModel(
        id: const Uuid().v4(),
        name: 'Demo User',
        email: identifier,
        phoneNumber: identifier,
        role: 'user',
        profileImage: 'https://i.pravatar.cc/150',
      );
      await _userBox!.put(newUser.id, newUser);
      _currentUser = newUser;
    } else {
      // Just pick the first one or find by email
      try {
        _currentUser = _userBox!.values.firstWhere(
            (u) => u.email == identifier || u.phoneNumber == identifier,
            orElse: () => _userBox!.values.first);
      } catch (e) {
        _currentUser = _userBox!.values.first;
      }
    }

    await _authBox!.put('current_user_id', _currentUser!.id);
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    await _authBox!.delete('current_user_id');
    _currentUser = null;
    notifyListeners();
  }

  void toggleRole() {
    if (_currentUser == null) return;
    _currentUser!.role = _currentUser!.role == 'user' ? 'worker' : 'user';
    _currentUser!.save();
    notifyListeners();
  }
}
