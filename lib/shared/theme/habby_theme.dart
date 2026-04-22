import 'package:flutter/material.dart';

class HabbyTheme {
  static const Color paper = Color(0xFFFFFBF4);
  static const Color ink = Color(0xFF2F2A26);
  static const Color sage = Color(0xFF7FA68B);
  static const Color mint = Color(0xFFBFE3D0);
  static const Color coral = Color(0xFFF18A7A);
  static const Color butter = Color(0xFFF5C85C);

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: sage,
        primary: sage,
        secondary: coral,
        tertiary: butter,
        surface: paper,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: paper,
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: ink,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    );
  }
}
