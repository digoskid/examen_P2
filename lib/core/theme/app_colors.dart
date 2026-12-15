import 'package:flutter/material.dart';

/// Flat color palette for a clean, squared Android Contacts aesthetic.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF4F6F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFECEFF4);
  static const Color border = Color(0xFFDDE2EA);

  static const Color textPrimary = Color(0xFF181C24);
  static const Color textSecondary = Color(0xFF5C6473);
  static const Color textHint = Color(0xFF8C95A4);

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEFF4FF);

  static const Color callAction = Color(0xFF16A34A);
  static const Color callActionLight = Color(0xFFECFDF3);

  static const Color smsAction = Color(0xFF0284C7);
  static const Color smsActionLight = Color(0xFFF0F9FF);

  static const Color danger = Color(0xFFDC2626);
  static const Color dangerLight = Color(0xFFFEF2F2);

  /// Flat avatar background colors assigned deterministically by contact name.
  static const List<Color> avatarPalette = [
    Color(0xFF2563EB),
    Color(0xFF0D9488),
    Color(0xFFD97706),
    Color(0xFF7C3AED),
    Color(0xFFDB2777),
    Color(0xFF059669),
    Color(0xFF4F46E5),
    Color(0xFF0284C7),
  ];

  static Color avatarColorFor(String seed) {
    if (seed.isEmpty) return avatarPalette.first;
    final int hash = seed.codeUnits.fold(0, (acc, c) => acc + c);
    return avatarPalette[hash % avatarPalette.length];
  }
}
