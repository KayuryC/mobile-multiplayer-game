import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _background = Color(0xFF09131B);
  static const _accent = Color(0xFF72E8EB);
  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: _background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _accent,
      brightness: Brightness.dark,
    ).copyWith(primary: _accent, surface: _background),
    textTheme: const TextTheme(
      displayMedium: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -2),
      titleLarge: TextStyle(fontWeight: FontWeight.w500),
      labelLarge: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 1),
    ),
  );
}
