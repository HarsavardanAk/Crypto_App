import 'package:flutter/material.dart';

const background = Color(0xFF0B0E11),
    surface = Color(0xFF151A21),
    border = Color(0xFF252C36),
    gold = Color(0xFFF0B90B),
    positive = Color(0xFF16C784),
    negative = Color(0xFFEA3943),
    muted = Color(0xFF848E9C);

class AppTheme {
  static ThemeData get dark => ThemeData.dark().copyWith(
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(primary: gold, surface: surface),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      indicatorColor: gold.withValues(alpha: .18),
    ),
  );
}
