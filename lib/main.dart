import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:memory_matching_game/screens/game_screen.dart';

/// Entry point for the Memory Matching Game application.
void main() {
  // Ensure Flutter is initialized before making system calls
  WidgetsFlutterBinding.ensureInitialized();

  // Polish: Make the status bar transparent for a more immersive look
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Lock orientation to portrait for a consistent grid layout
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MemoryMatchApp());
}

class MemoryMatchApp extends StatelessWidget {
  const MemoryMatchApp({super.key});

  static const String appTitle = 'Memory Match';
  static const Color brandColor = Color(0xFF6C63FF);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      // Light theme configuration
      theme: _buildTheme(Brightness.light),
      // Added Dark Mode support
      darkTheme: _buildTheme(Brightness.dark),
      // Automatically switch theme based on system settings
      themeMode: ThemeMode.system,
      home: GameScreen(),
    );
  }

  /// Centralized theme builder to keep the build method clean and consistent.
  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: brandColor,
        brightness: brightness,
      ),
      // Define global button styles to simplify UI code elsewhere
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
