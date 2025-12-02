import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Service for managing background music and sound effects
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _musicPlayer = AudioPlayer();
  bool _isInitialized = false;
  bool _isMusicPlaying = false;

  bool get isMusicPlaying => _isMusicPlaying;

  /// Initialize the audio service
  Future<void> init() async {
    if (_isInitialized) return;

    // Set release mode to loop for background music
    await _musicPlayer.setReleaseMode(ReleaseMode.loop);

    // Listen to player state changes
    _musicPlayer.onPlayerStateChanged.listen((state) {
      _isMusicPlaying = state == PlayerState.playing;
    });

    _isInitialized = true;
  }

  /// Play background music
  /// TODO: Add high-speed techno music file here
  /// Path: assets/audio/background_music.mp3
  /// Format: MP3, OGG, or WAV
  /// Recommended: 140-160 BPM techno loop
  Future<void> playBackgroundMusic() async {
    try {
      // For now, we'll attempt to play the music file
      // If the file doesn't exist, it will fail silently
      await _musicPlayer.play(AssetSource('audio/background_music.mp3'));
      _isMusicPlaying = true;
    } catch (e) {
      // Music file not found - this is expected until user adds the file
      // Fail silently for now
      debugPrint('Background music file not found: $e');
    }
  }

  /// Stop background music
  Future<void> stopBackgroundMusic() async {
    await _musicPlayer.stop();
    _isMusicPlaying = false;
  }

  /// Pause background music
  Future<void> pauseBackgroundMusic() async {
    await _musicPlayer.pause();
    _isMusicPlaying = false;
  }

  /// Resume background music
  Future<void> resumeBackgroundMusic() async {
    await _musicPlayer.resume();
    _isMusicPlaying = true;
  }

  /// Set music volume (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    await _musicPlayer.setVolume(volume.clamp(0.0, 1.0));
  }

  /// Dispose the audio service
  void dispose() {
    _musicPlayer.dispose();
  }
}
