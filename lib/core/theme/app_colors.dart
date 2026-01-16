import 'package:flutter/material.dart';

/// Centralized color palette for the application
/// Follows Material 3 design guidelines
class AppColors {
  AppColors._();

  // Primary colors - Deep Indigo/Blue
  static const Color primary = Color(0xFF3F51B5); // Indigo 500
  static const Color primaryLight = Color(0xFF7986CB); // Indigo 300
  static const Color primaryDark = Color(0xFF303F9F); // Indigo 700

  // Secondary colors - Teal/Cyan
  static const Color secondary = Color(0xFF009688); // Teal 500
  static const Color secondaryLight = Color(0xFF4DB6AC); // Teal 300
  static const Color secondaryDark = Color(0xFF00796B); // Teal 700

  // Accent colors - Soft Orange
  static const Color accent = Color(0xFFFF9800); // Orange 500
  static const Color accentLight = Color(0xFFFFB74D); // Orange 300
  static const Color accentDark = Color(0xFFF57C00); // Orange 700

  // Background colors
  static const Color background = Color(0xFFF5F5F5); // Light Gray
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceVariant = Color(0xFFF0F0F0); // Lighter Gray

  // Text colors
  static const Color textPrimary = Color(0xFF212121); // Dark Gray
  static const Color textSecondary = Color(0xFF757575); // Medium Gray
  static const Color textTertiary = Color(0xFF9E9E9E); // Light Gray

  // Error and success
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);

  // Gradient colors for UI enhancements
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryDark],
  );

  static const LinearGradient avatarGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, secondaryLight],
  );
}
