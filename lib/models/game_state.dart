import 'package:flutter/foundation.dart';
import 'package:tap_game/services/settings_service.dart';
import 'package:tap_game/services/audio_service.dart';

/// State management for game settings and audio
class GameState extends ChangeNotifier {
  final SettingsService _settingsService = SettingsService();
  final AudioService _audioService = AudioService();

  double _musicVolume = 0.7;
  bool _musicEnabled = true;
  int _highScore = 0;

  double get musicVolume => _musicVolume;
  bool get musicEnabled => _musicEnabled;
  int get highScore => _highScore;

  /// Initialize the game state
  Future<void> init() async {
    await _settingsService.init();
    await _audioService.init();

    // Load settings
    _musicVolume = _settingsService.musicVolume;
    _musicEnabled = _settingsService.musicEnabled;
    _highScore = _settingsService.highScore;

    // Apply audio settings
    await _audioService.setVolume(_musicVolume);

    // Start music if enabled
    if (_musicEnabled) {
      await _audioService.playBackgroundMusic();
    }

    notifyListeners();
  }

  /// Set music volume
  Future<void> setMusicVolume(double volume) async {
    _musicVolume = volume;
    await _settingsService.setMusicVolume(volume);
    await _audioService.setVolume(volume);
    notifyListeners();
  }

  /// Toggle music on/off
  Future<void> setMusicEnabled(bool enabled) async {
    _musicEnabled = enabled;
    await _settingsService.setMusicEnabled(enabled);

    if (enabled) {
      await _audioService.playBackgroundMusic();
    } else {
      await _audioService.stopBackgroundMusic();
    }

    notifyListeners();
  }

  /// Update high score
  Future<void> updateHighScore(int score) async {
    if (score > _highScore) {
      _highScore = score;
      await _settingsService.setHighScore(score);
      notifyListeners();
    }
  }

  /// Get audio service for direct access if needed
  AudioService get audioService => _audioService;
}
