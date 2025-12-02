import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tap_game/utils/constants.dart';
import 'package:tap_game/widgets/tap_button.dart';
import 'package:tap_game/screens/game_over_screen.dart';

/// Game screen with timer, tap counter, and tap button
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int _timeRemaining = AppConstants.gameDurationSeconds;
  int _tapCount = 0;
  Timer? _timer;
  bool _isGameActive = false;
  final List<_FloatingText> _floatingTexts = [];

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  void _startGame() {
    setState(() {
      _isGameActive = true;
      _timeRemaining = AppConstants.gameDurationSeconds;
      _tapCount = 0;
      _floatingTexts.clear();
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeRemaining--;
      });

      if (_timeRemaining <= 0) {
        _endGame();
      }
    });
  }

  void _endGame() {
    _timer?.cancel();
    setState(() {
      _isGameActive = false;
    });

    // Navigate to game over screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GameOverScreen(score: _tapCount),
      ),
    );
  }

  void _handleTap() {
    if (!_isGameActive) return;

    setState(() {
      _tapCount++;

      // Add floating +1 text
      _floatingTexts.add(_FloatingText(
        key: UniqueKey(),
        onComplete: () {
          setState(() {
            _floatingTexts.removeAt(0);
          });
        },
      ));
    });
  }

  Color _getTimerColor() {
    if (_timeRemaining <= 3) {
      return Colors.red;
    } else if (_timeRemaining <= 5) {
      return Colors.orange;
    } else {
      return AppConstants.textColorLight;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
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
        child: SafeArea(
          child: Stack(
            children: [
              // Main game content
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Timer Display
                  Column(
                    children: [
                      const Text(
                        'TIME',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppConstants.textColorLight,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 300),
                        style: TextStyle(
                          fontSize: 64,
                          color: _getTimerColor(),
                          fontWeight: FontWeight.bold,
                        ),
                        child: Text('$_timeRemaining'),
                      ),
                      const Text(
                        'SECONDS',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppConstants.textColorLight,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),

                  // Tap Button
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      TapButton(
                        onTap: _handleTap,
                        isActive: _isGameActive,
                      ),
                      // Floating +1 texts
                      ..._floatingTexts,
                    ],
                  ),

                  // Score Display
                  Column(
                    children: [
                      const Text(
                        'TAPS',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppConstants.textColorLight,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$_tapCount',
                        style: const TextStyle(
                          fontSize: 64,
                          color: AppConstants.textColorLight,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Back button (top-left)
              Positioned(
                top: 16,
                left: 16,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 32,
                  ),
                  onPressed: () {
                    _timer?.cancel();
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating +1 text animation
class _FloatingText extends StatefulWidget {
  final VoidCallback onComplete;

  const _FloatingText({super.key, required this.onComplete});

  @override
  State<_FloatingText> createState() => _FloatingTextState();
}

class _FloatingTextState extends State<_FloatingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _offsetAnimation = Tween<double>(begin: 0, end: -80).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward().then((_) {
      widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offsetAnimation.value),
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: const Text(
              '+1',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 4.0,
                    color: Colors.black26,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
