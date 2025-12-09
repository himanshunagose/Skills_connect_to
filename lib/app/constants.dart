import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF6C63FF); // Modern Violet
  static const primaryDark = Color(0xFF5A52D5);
  static const accent = Color(0xFF00C853); // Green for success/money
  static const warning = Color(0xFFFFAB00);
  static const error = Color(0xFFD50000);

  static const surfaceLight = Color(0xFFFFFFFF);
  static const backgroundLight = Color(0xFFF8F9FA);
  static const textPrimaryLight = Color(0xFF1A1A1A);
  static const textSecondaryLight = Color(0xFF757575);

  static const surfaceDark = Color(0xFF1E1E2C);
  static const backgroundDark = Color(0xFF121212);
  static const textPrimaryDark = Color(0xFFE0E0E0);
  static const textSecondaryDark = Color(0xFFA0A0A0);

  static const glassBorder = Colors.white24;
}

class AppConstants {
  static const appName = 'SkillConnect Pro';
  static const currencySymbol = '\$';

  // Hive Boxes
  static const kUserBox = 'userBox';
  static const kJobsBox = 'jobsBox';
  static const kAuthBox = 'authBox';
  static const kChatsBox = 'chatsBox';
  static const kCommentsBox = 'commentsBox';

  // Pref Keys
  static const kIsFirstLaunch = 'isFirstLaunch';
  static const kThemeMode = 'themeMode';
}
