import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tap_game/models/game_state.dart';
import 'package:tap_game/utils/constants.dart';
import 'package:tap_game/screens/main_menu_screen.dart';

/// Loading screen with progress animation (0% to 100%)
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _controller = AnimationController(
      duration: AppConstants.loadingDuration,
      vsync: this,
    );

    // Create progress animation from 0.0 to 1.0
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Initialize game state
    _initializeGameState();

    // Start animation
    _controller.forward();

    // Navigate to main menu when animation completes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && _isInitialized) {
        _navigateToMainMenu();
      }
    });
  }

  Future<void> _initializeGameState() async {
    final gameState = Provider.of<GameState>(context, listen: false);
    await gameState.init();
    setState(() {
      _isInitialized = true;
    });
  }

  void _navigateToMainMenu() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const MainMenuScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: AppConstants.mediumAnimation,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Game Title
              const Text(
                'TAP GAME',
                style: TextStyle(
                  fontSize: AppConstants.titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textColorLight,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 60),

              // Progress Indicator
              AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return Column(
                    children: [
                      // Circular Progress Indicator
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: CircularProgressIndicator(
                          value: _progressAnimation.value,
                          strokeWidth: 8,
                          backgroundColor: Colors.white.withAlpha(76),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Percentage Text
                      Text(
                        'Loading... ${(_progressAnimation.value * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppConstants.textColorLight,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
