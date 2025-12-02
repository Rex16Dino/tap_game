import 'package:shared_preferences/shared_preferences.dart';
import 'package:tap_game/utils/constants.dart';

/// Service for managing app settings using SharedPreferences
class SettingsService {
  static final SettingsService _instance = SettingsService._internal();
  factory SettingsService() => _instance;
  SettingsService._internal();

  SharedPreferences? _prefs;

  /// Initialize the settings service
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Music Volume (0.0 to 1.0)
  double get musicVolume {
    return _prefs?.getDouble(AppConstants.volumeKey) ?? 0.7;
  }

  Future<void> setMusicVolume(double volume) async {
    await _prefs?.setDouble(AppConstants.volumeKey, volume);
  }

  // Music Enabled/Disabled
  bool get musicEnabled {
    return _prefs?.getBool(AppConstants.musicEnabledKey) ?? true;
  }

  Future<void> setMusicEnabled(bool enabled) async {
    await _prefs?.setBool(AppConstants.musicEnabledKey, enabled);
  }

  // High Score
  int get highScore {
    return _prefs?.getInt(AppConstants.highScoreKey) ?? 0;
  }

  Future<void> setHighScore(int score) async {
    final currentHighScore = highScore;
    if (score > currentHighScore) {
      await _prefs?.setInt(AppConstants.highScoreKey, score);
    }
  }

  /// Clear all settings (for testing purposes)
  Future<void> clearAll() async {
    await _prefs?.clear();
  }
}
