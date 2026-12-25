import 'package:flutter/material.dart';

/// Application color palette
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primaryLight = Color(0xFF5B4BE0);
  static const Color primaryDark = Color(0xFF9C8EFF);

  // Secondary Colors
  static const Color secondaryLight = Color(0xFF2C6FBF);
  static const Color secondaryDark = Color(0xFF9CCBF5);

  // Background Colors
  static const Color backgroundLight = Color(0xFFF4F2FF);
  static const Color backgroundDark = Color(0xFF120A38);

  // Surface Colors
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF211658);

  // Card Colors
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF211658);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1B1147);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryLight = Color(0xFF5D5590);
  static const Color textSecondaryDark = Color(0xFFCFC9F2);

  // Accent Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // Fortune Colors
  static const Color fortuneLove = Color(0xFFE91E63);
  static const Color fortuneMoney = Color(0xFF4CAF50);
  static const Color fortuneCareer = Color(0xFF2196F3);
  static const Color fortuneGeneral = Color(0xFF9C27B0);

  // Zodiac Colors
  static const Map<String, Color> zodiacColors = {
    'aries': Color(0xFFE53935),
    'taurus': Color(0xFF8BC34A),
    'gemini': Color(0xFFFFEB3B),
    'cancer': Color(0xFF90CAF9),
    'leo': Color(0xFFFF9800),
    'virgo': Color(0xFF795548),
    'libra': Color(0xFFE91E63),
    'scorpio': Color(0xFF6D4C41),
    'sagittarius': Color(0xFF9C27B0),
    'capricorn': Color(0xFF607D8B),
    'aquarius': Color(0xFF00BCD4),
    'pisces': Color(0xFF3F51B5),
  };
}
