import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF3AAE63);
  static const Color primaryDark = Color(0xFF2E8B57);
  static const Color background = Color(0xFFF5F5F0);
  static const Color textDark = Color(0xFF1F2937);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color accent = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color cardLight = Colors.white;
  static const Color cardDark = Color(0xFF374151);
  static const Color surfaceDark = Color(0xFF111827);
  static const Color surfaceDarkElevated = Color(0xFF1F2937);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x003AAE63), Color(0xCC2E8B57)],
  );

  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x40FFFFFF),
      Color(0x15FFFFFF),
    ],
  );
}
