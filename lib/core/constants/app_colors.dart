import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF2F5D50);
  static const secondary = Color(0xFFB7D7A8);
  static const accent = Color(0xFFD4AF37);
  static const background = Color(0xFFF1F8E9);

  static const textDark = Color(0xFF1C1C1C);
  static const textLight = Color(0xFF6B6B6B);

  static const white = Colors.white;

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0F3D2E),
      primary,
      Color(0xFF97B67A),
    ],
  );
}