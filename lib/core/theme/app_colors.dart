import 'package:flutter/material.dart';

class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  static const Color primary = Color(0xFF1ABCB0);
  static const Color primaryDark = Color(0xFF0F8C83);
  static const Color primaryLight = Color(0xFF4DCDC5);
  static const Color accent = Color(0xFF06D6A0);
  static const Color background = Color(0xFFF6F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color navy = Color(0xFF0D1B2A);
  static const Color navyDark = Color(0xFF07111C);
  static const Color textPrimary = Color(0xFF1A2332);
  static const Color textSecondary = Color(0xFF6B7A8D);
  static const Color textLight = Color(0xFFAAB4C0);
  static const Color cardShadow = Color(0x0F1A2332);

  static const List<Color> featureColors = [
    Color(0xFF6C63FF),
    Color(0xFF06D6A0),
    Color(0xFFFF6B6B),
    Color(0xFFFFBE0B),
    Color(0xFF3A86FF),
    Color(0xFFFF006E),
  ];

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1ABCB0), Color(0xFF06D6A0)],
  );

  static const LinearGradient pricingGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F8C83), Color(0xFF1ABCB0), Color(0xFF4DCDC5)],
  );
}
