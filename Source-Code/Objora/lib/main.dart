import 'screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const ObjoraApp());

class ObjoraApp extends StatelessWidget {
  const ObjoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Objora',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF6A1B9A),
          secondary: const Color(0xFF00BCD4),
          surface: Colors.white,
          onSurface: Colors.black87,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFBA68C8),
          secondary: const Color(0xFF03DAC6),
          surface: Colors.grey[900]!,
          onSurface: Colors.white70,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[850],
      ),
      themeMode: ThemeMode.system,
      // Splash screen is the initial route; transition to HomeScreen after a delay
      home: const SplashScreen(),
      // Optional: remove debug banner
      debugShowCheckedModeBanner: false,
    );
  }
}