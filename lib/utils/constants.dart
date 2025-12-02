import 'package:flutter/material.dart';

/// App-wide constants and configuration values
class AppConstants {
  // Color Scheme
  static const Color primaryColor = Color(0xFF667EEA);
  static const Color secondaryColor = Color(0xFF764BA2);
  static const Color textColorLight = Colors.white;
  static const Color textColorDark = Color(0xFF333333);
  static const Color accentColor = Color(0xFFFF6B6B);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration loadingDuration = Duration(seconds: 3);

  // Game Settings
  static const int gameDurationSeconds = 10;

  // Audio Paths
  static const String backgroundMusicPath = 'assets/audio/background_music.mp3';

  // Image Paths
  static const String loadingBackgroundPath = 'assets/images/loading_background.png';

  // Settings Keys
  static const String volumeKey = 'music_volume';
  static const String musicEnabledKey = 'music_enabled';
  static const String highScoreKey = 'high_score';

  // Typography
  static const double titleFontSize = 48.0;
  static const double bodyFontSize = 18.0;
  static const double buttonFontSize = 18.0;

  // Prevent instantiation
  AppConstants._();
}
