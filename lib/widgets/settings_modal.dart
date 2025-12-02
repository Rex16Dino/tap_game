import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tap_game/models/game_state.dart';
import 'package:tap_game/utils/constants.dart';

/// Settings modal with volume control and music toggle
class SettingsModal extends StatelessWidget {
  const SettingsModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.textColorDark,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Music Toggle
              Consumer<GameState>(
                builder: (context, gameState, child) {
                  return Row(
                    children: [
                      Icon(
                        gameState.musicEnabled
                            ? Icons.music_note
                            : Icons.music_off,
                        color: AppConstants.primaryColor,
                        size: 32,
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'Background Music',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Switch(
                        value: gameState.musicEnabled,
                        onChanged: (value) {
                          gameState.setMusicEnabled(value);
                        },
                        activeColor: AppConstants.primaryColor,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 32),

              // Volume Control
              Consumer<GameState>(
                builder: (context, gameState, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _getVolumeIcon(gameState.musicVolume),
                            color: AppConstants.primaryColor,
                            size: 32,
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            'Music Volume',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: gameState.musicVolume,
                              min: 0.0,
                              max: 1.0,
                              divisions: 10,
                              label:
                                  '${(gameState.musicVolume * 100).toInt()}%',
                              activeColor: AppConstants.primaryColor,
                              onChanged: gameState.musicEnabled
                                  ? (value) {
                                      gameState.setMusicVolume(value);
                                    }
                                  : null,
                            ),
                          ),
                          SizedBox(
                            width: 50,
                            child: Text(
                              '${(gameState.musicVolume * 100).toInt()}%',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getVolumeIcon(double volume) {
    if (volume == 0) {
      return Icons.volume_mute;
    } else if (volume < 0.5) {
      return Icons.volume_down;
    } else {
      return Icons.volume_up;
    }
  }
}
