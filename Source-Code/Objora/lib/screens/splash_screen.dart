import 'package:flutter/material.dart';
import 'home_screen.dart';

/// Splash screen shown when the app launches.
/// Features:
/// - Heritage-themed background with subtle color palette
/// - Objora logo centered with app name
/// - Smooth fade-in animation
/// - Automatic transition to HomeScreen after a brief delay
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Animation controller for the fade-in transition
  late final AnimationController _controller;
  // Animation for opacity
  late final Animation<double> _animation;

  // Duration the splash screen is displayed
  static const _splashDuration = Duration(seconds: 2);
  // Animation transition duration
  static const _transitionDuration = Duration(milliseconds: 800);

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _controller = AnimationController(
      duration: _transitionDuration,
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    // Start the fade-in animation
    _controller.forward();

    // Navigate to home screen after splash duration
    Future.delayed(_splashDuration, () {
      if (mounted) {
        // Remove the splash route and show the home screen
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine if we're in dark mode based on platform theme
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Heritage-inspired color palette that adapts to light/dark mode
    final ColorScheme colorScheme = ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: isDark ? const Color(0xFFBA68C8) : const Color(0xFF6A1B9A),
      onPrimary: Colors.white,
      secondary: isDark ? Color(0xFF03DAC6) : Color(0xFF00BCD4),
      onSecondary: Colors.black87,
      surface: isDark ? Colors.grey[900]! : Colors.grey[50]!,
      onSurface: isDark ? Colors.white70 : Colors.black87,
      error: Colors.red,
      onError: Colors.white,
      background: isDark ? Colors.grey[850]! : Colors.white,
      onBackground: Colors.black,
    );

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Opacity(
              opacity: _animation.value,
              child: child,
            );
          },
          child: _buildLogo(),
        ),
      ),
    );
  }

  /// The main logo widget with heritage-inspired design.
  Widget _buildLogo() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Decorative circle with heritage gradient colors
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.circle,
            // Gradient representing heritage colors (purple to cyan)
            gradient: LinearGradient(
              colors: [
                colorScheme.primary,
                colorScheme.secondary,
              ],
              stops: const [0.0, 0.5],
            ),
          ),
          child: Center(
            // Objora wordmark icon
            child: Transform.scale(
              scale: 0.6,
              child: Icon(
                Icons.article,
                size: 60,
                color: colorScheme.onPrimary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        // App name with elegant typography
        Text(
          'Objora',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                color: colorScheme.onSurface,
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        // Subtitle hinting at the heritage focus
        Text(
          'Heritage Objects',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}