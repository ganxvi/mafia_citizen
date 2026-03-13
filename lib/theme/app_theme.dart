import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette
  static const Color bgDarkRed = Color(0xFF7A1E1E);
  static const Color bgDeepRed = Color(0xFF5C1515);
  static const Color cardBeige = Color(0xFFF5EFE6);
  static const Color cardCream = Color(0xFFFAF6F0);
  static const Color gold = Color(0xFFC8A46B);
  static const Color goldDark = Color(0xFFAA8A55);
  static const Color goldLight = Color(0xFFE2C890);
  static const Color blackText = Color(0xFF1A1A1A);
  static const Color darkRed = Color(0xFF4A0E0E);
  static const Color mafiaRed = Color(0xFF8B0000);
  static const Color detectiveBlue = Color(0xFF1A3A5C);
  static const Color doctorGreen = Color(0xFF1A4A2E);
  static const Color civilianGold = Color(0xFF7A5C1E);

  static ThemeData get theme => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: bgDarkRed),
        useMaterial3: true,
        scaffoldBackgroundColor: bgDarkRed,
      );
}

class AppStrings {
  static const String appTitle = 'MAFIA';
  static const String subtitle = 'Daily Delights & Citizen Game';
}