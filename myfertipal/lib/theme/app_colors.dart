import 'package:flutter/material.dart';

/// Centralized color palette for the app, matching the fertility
/// tracker design system (soft greens, warm neutrals, pink accents).
class AppColors {
  AppColors._();

  // Primary brand greens
  static const Color primaryDark = Color(0xFF1B4332);
  static const Color primary = Color(0xFF2D6A4F);
  static const Color primaryMedium = Color(0xFF52A88C);
  static const Color primaryLight = Color(0xFFA8D5C4);
  static const Color primarySurface = Color(0xFFE3F0E9);
  static const Color primaryPale = Color(0xFFEFF7F3);

  // Backgrounds & surfaces
  static const Color scaffoldBackground = Color(0xFFF4F7F6);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF1A2E28);
  static const Color textSecondary = Color(0xFF5C6E68);
  static const Color textTertiary = Color(0xFF8A9A94);

  // Accents
  static const Color pinkAccent = Color(0xFFE8739A);
  static const Color pinkSurface = Color(0xFFFBE4EC);
  static const Color redBadge = Color(0xFFE24C4C);
  static const Color amberSurface = Color(0xFFFBEEDB);
  static const Color amberIcon = Color(0xFFF0B94A);
  static const Color purpleSurface = Color(0xFFEDE3F5);
  static const Color purpleIcon = Color(0xFF9B6BC7);
  static const Color blueSurface = Color(0xFFDCEFF3);
  static const Color blueIcon = Color(0xFF4FA6BE);

  // Borders / dividers
  static const Color divider = Color(0xFFECEFEE);
  static const Color trackBackground = Color(0xFFDCEDE5);

  static const List<Color> ringGradient = [
    Color(0xFF74C69D),
    Color(0xFF1B4332),
  ];
}