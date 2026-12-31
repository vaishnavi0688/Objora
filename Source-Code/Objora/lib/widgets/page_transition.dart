import 'package:flutter/material.dart';

/// Provides reusable page transition animations for the Objora app.
/// Ensures consistent navigation animations across all screens.
class PageTransition {
  /// Material page route with fade-in/slide transition
  static Route<dynamic> materialPageRoute({
    required Widget builder,
    RouteSettings? settings,
    bool reverse = false,
    double duration = 300,
  }) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => builder,
      transitionDelegate:
          _SlideFadeTransitionDelegate(duration: duration, reverse: reverse),
      settings: settings,
    );
  }
}

/// Slide-fade transition delegate for page routing
class _SlideFadeTransitionDelegate extends TransitionDelegate {
  final double duration;
  final bool reverse;

  _SlideFadeTransitionDelegate({
    required this.duration,
    required this.reverse,
  });

  @override
  Widget build(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOut,
    );

    return FadeTransition(
      opacity: curvedAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: reverse ? const Offset(1.0, 0.0) : const Offset(-1.0, 0.0),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: child,
      ),
    );
  }
}