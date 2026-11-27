import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF3F8CFF);
  static const Color brightYellow = Color(0xFFFFD12F);
  static const Color playfulCoral = Color(0xFFFF6584);
  static const Color mintGreen = Color(0xFF2EC4B6);
  static const Color purpleFun = Color(0xFF845EC2);
  static const Color creamBg = Color(0xFFFFFDF5);
  static const Color textDark = Color(0xFF2C3E50);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: creamBg,
      primaryColor: primaryBlue,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        primary: primaryBlue,
        secondary: brightYellow,
        surface: Colors.white,
      ),
      fontFamily: 'Cairo',
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 6,
        shadowColor: primaryBlue.withValues(alpha: 0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textDark),
        titleTextStyle: TextStyle(
          color: textDark,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
