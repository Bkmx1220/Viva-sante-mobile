import 'package:flutter/material.dart';

/// Palette officielle VivaSanté
/// Utiliser uniquement ces couleurs dans toute l'application.
class AppColors {
  AppColors._();

  // ===========================
  // PRIMARY
  // ===========================

  static const Color primary = Color(0xFF22C55E);
  static const Color primaryDark = Color(0xFF16A34A);
  static const Color primaryLight = Color(0xFFDCFCE7);

  // ===========================
  // BACKGROUND
  // ===========================

  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color card = Colors.white;

  // ===========================
  // TEXT
  // ===========================

  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // ===========================
  // BORDER
  // ===========================

  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF3F4F6);

  // ===========================
  // STATUS
  // ===========================

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ===========================
  // HEALTH COLORS
  // ===========================

  static const Color calories = Color(0xFFFF6B6B);
  static const Color water = Color(0xFF38BDF8);
  static const Color protein = Color(0xFF8B5CF6);
  static const Color workout = Color(0xFFFF8C42);

  // ===========================
  // DARK MODE
  // ===========================

  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkCard = Color(0xFF1E293B);

  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFFCBD5E1);

  static const Color darkBorder = Color(0xFF334155);
}
