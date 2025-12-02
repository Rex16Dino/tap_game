# Tap Game - Flutter Mobile Game

A fast-paced mobile tap game built with Flutter featuring smooth animations, audio integration, and persistent settings.

## Features

### Core Gameplay
- **10-Second Challenge**: Test your tapping speed in 10-second rounds
- **Real-Time Scoring**: Track your taps with instant visual feedback
- **High Score Tracking**: Automatically saves your best score
- **Floating Animations**: See +1 animations float up with each tap
- **Dynamic Timer**: Color-coded countdown (white → orange → red)

### User Interface
- **Professional Loading Screen**: Smooth 0-100% progress animation with gradient background
- **Main Menu**: Clean, modern interface with high score display
- **Game Over Screen**: Detailed results with "New High Score" celebration
- **Settings Panel**: Easy-to-access slide-up modal

### Audio & Settings
- **Background Music**: Looping music support with volume control
- **Music Toggle**: Enable/disable music on the fly
- **Volume Slider**: Fine-tune music volume (0-100%)
- **Persistent Settings**: All preferences saved using SharedPreferences

### Technical Features
- **State Management**: Provider pattern for efficient state handling
- **Smooth Animations**: 60 FPS animations throughout the app
- **Portrait Mode**: Locked orientation for consistent experience
- **Cross-Platform**: Supports iOS and Android

## Project Structure

```
tap_game/
├── lib/
│   ├── main.dart                 # App entry point with Provider setup
│   ├── screens/
│   │   ├── loading_screen.dart   # Splash screen with progress animation
│   │   ├── main_menu_screen.dart # Main menu with start button
│   │   ├── game_screen.dart      # Game logic and timer
│   │   └── game_over_screen.dart # Results and score display
│   ├── widgets/
│   │   ├── settings_button.dart  # Top-left settings button
│   │   ├── settings_modal.dart   # Settings panel with controls
│   │   └── tap_button.dart       # Main tap button with animation
│   ├── services/
│   │   ├── audio_service.dart    # Background music management
│   │   └── settings_service.dart # SharedPreferences wrapper
│   ├── models/
│   │   └── game_state.dart       # Provider state management
│   └── utils/
│       └── constants.dart        # App-wide constants and colors
├── assets/
│   ├── images/                   # Image assets
│   └── audio/                    # Audio files
└── test/
    └── widget_test.dart          # Basic widget tests
```

## Installation & Setup

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / Xcode for mobile development
- A physical device or emulator

### Steps

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd tap_game
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Adding Custom Background Music

The app supports background music but requires you to add your own audio file.

### Instructions:

1. **Prepare your music file**
   - Format: MP3, OGG, or WAV
   - Recommended: High-speed techno loop (140-160 BPM)
   - Length: 10-15 seconds for seamless looping
   - Keep file size reasonable for mobile (< 1MB recommended)

2. **Add the file**
   - Place your music file in: `assets/audio/`
   - Rename it to: `background_music.mp3`

3. **Music Requirements** (Optional but recommended)
   - BPM: 140-160 (high-energy techno)
   - Key: Minor key (A minor, E minor)
   - Structure: Simple 4-bar loop
   - Instruments: Kick drum (4/4), hi-hats, bassline, synth lead

4. **Music Sources**
   - Create your own using music production software
   - Download royalty-free loops from:
     - [Freesound.org](https://freesound.org)
     - [Incompetech.com](https://incompetech.com)
     - [Purple Planet Music](https://www.purple-planet.com)

5. **Test the music**
   - Run the app
   - Open settings (gear icon)
   - Toggle music on
   - Adjust volume as needed

### Without Music
The app will run perfectly fine without a music file. It will simply fail silently and continue operating normally.

## Color Scheme

The app uses a modern purple/blue gradient theme:

- **Primary Color**: `#667EEA` (Purple-Blue)
- **Secondary Color**: `#764BA2` (Deep Purple)
- **Accent Color**: `#FF6B6B` (Bright Red for buttons)
- **Text Colors**: White and dark grey

You can customize these in `lib/utils/constants.dart`.

## Game Settings

### Customizable Parameters

In `lib/utils/constants.dart`, you can adjust:

```dart
static const int gameDurationSeconds = 10;  // Game duration
static const Duration loadingDuration = Duration(seconds: 3);  // Loading time
```

### Default Settings
- Music Volume: 70%
- Music Enabled: Yes
- Game Duration: 10 seconds
- Loading Screen: 3 seconds

## Development

### Running Tests
```bash
flutter test
```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

### Code Analysis
```bash
flutter analyze
```

## Dependencies

- **flutter**: SDK
- **provider** (^6.1.2): State management
- **audioplayers** (^6.1.0): Audio playback
- **shared_preferences** (^2.3.3): Settings persistence
- **cupertino_icons** (^1.0.8): iOS-style icons

## Git Workflow

This project follows a feature-branch workflow:

- **Phase 1**: Project setup and dependencies
- **Phase 2**: Loading screen implementation
- **Phase 3**: Main menu and settings
- **Phase 4**: Audio system
- **Phase 5**: Game mechanics and game over screen
- **Phase 6**: Polish and documentation

Each phase has been committed separately for clear project history.

## Known Issues / Future Enhancements

- [ ] Add sound effects for taps and game over
- [ ] Implement leaderboard system
- [ ] Add difficulty levels (15s, 30s modes)
- [ ] Add haptic feedback on tap
- [ ] Add particle effects/confetti on high scores
- [ ] Implement achievements system
- [ ] Add share score functionality
- [ ] Support for landscape mode

## Performance Tips

- The app is optimized for 60 FPS on most modern devices
- If experiencing lag, try:
  - Reducing animation complexity
  - Disabling background music
  - Testing on a physical device instead of emulator

## License

This project is open source and available under the MIT License.

## Credits

Built with Flutter and love by Claude Code.

## Support

For issues or questions:
- Check the [Flutter documentation](https://docs.flutter.dev/)
- Review the code comments in `lib/` files
- All major components have detailed documentation

---

**Enjoy tapping!** 🎮
