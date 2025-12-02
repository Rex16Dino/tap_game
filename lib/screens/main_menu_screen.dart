import 'package:flutter/material.dart';
import 'package:tap_game/utils/constants.dart';

/// Main menu screen (placeholder - will be fully implemented in Phase 3)
class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppConstants.primaryColor,
              AppConstants.secondaryColor,
            ],
          ),
        ),
        child: const Center(
          child: Text(
            'MAIN MENU\n(Coming Soon)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppConstants.textColorLight,
            ),
          ),
        ),
      ),
    );
  }
}
