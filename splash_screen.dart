import 'dart:async';
import 'package:flutter/material.dart';
import 'main.dart';
import 'settings_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _loadingTimer;
  double _progress = 0.0;
  String _loadingText = "";
  bool _isLocalizedInitialized = false;

  @override
  void initState() {
    super.initState();
    // Start the progress timer immediately when the screen initializes
    _startLoading();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Safe context lookups are performed here instead of initState()
    // This prevents the framework compilation error (red underline)
    if (!_isLocalizedInitialized) {
      _updateLoadingText(_progress);
      _isLocalizedInitialized = true;
    }
  }

  @override
  void dispose() {
    // Cancel the periodic timer to prevent memory leaks when navigating away
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _startLoading() {
    // Total duration: 3000ms (3 seconds) -> 30ms * 100 steps
    _loadingTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        if (_progress < 1.0) {
          _progress += 0.01;
          _updateLoadingText(_progress);
        } else {
          timer.cancel();
          _navigateToHome();
        }
      });
    });
  }

  void _updateLoadingText(double currentProgress) {
    bool isTa = false;

    // Defensive lookup to ensure test execution or fast boots don't crash the engine
    if (mounted) {
      try {
        final appState = AppStateContainer.of(context);
        isTa = appState.currentLanguage == 'ta';
      } catch (_) {
        isTa = false; // Fallback to English smoothly if AppStateContainer isn't ready
      }
    }

    // Dynamic phrase selector based on language flag and current step progress
    if (currentProgress < 0.33) {
      _loadingText = isTa ? "தயாராகிறது..." : "Preparing this...";
    } else if (currentProgress < 0.66) {
      _loadingText = isTa ? "உங்களுக்காக வடிவமைக்கப்படுகிறது..." : "Preparing for you...";
    } else {
      _loadingText = isTa ? "இதோ முடிந்தது..." : "Almost ready...";
    }
  }

  void _navigateToHome() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const PlantPropagationApp()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ensures real-time translation sync if hot-reloading changes language mid-stream
    _updateLoadingText(_progress);

    return Scaffold(
      body: Stack(
        children: [
          // 1. FULL CANVAS BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // 2. TEXT AND PROGRESS LINE CONTENT OVERLAY
          Align(
            alignment: const Alignment(0, 0.25),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 55),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // THE GOLDEN LINEAR PROGRESS TRACK
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFE6D5A7).withOpacity(0.4),
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _progress,
                        backgroundColor: Colors.white.withOpacity(0.05),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFE6D5A7), // Matches your plant app's theme palette
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // GLOWING ANIMATED TEXT SWITCHER
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: Text(
                      _loadingText,
                      key: ValueKey<String>(_loadingText),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFFE6D5A7),
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'Serif',
                        shadows: [
                          Shadow(
                            blurRadius: 15.0,
                            color: const Color(0xFFE6D5A7).withOpacity(0.7),
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}