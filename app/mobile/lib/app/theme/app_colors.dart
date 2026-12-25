import 'package:material_ui/material_ui.dart';

/// Provisional ASCEND color tokens (deep navy, electric blue, violet accents).
///
/// Final palette and contrast audit will be locked in the Design System phase.
abstract final class AppColors {
  // Brand accents
  static const Color deepNavy = Color(0xFF0B132B);
  static const Color midnightSurface = Color(0xFF131D3A);
  static const Color electricBlue = Color(0xFF2563EB);
  static const Color electricBlueLight = Color(0xFF60A5FA);
  static const Color violetAccent = Color(0xFF7C3AED);
  static const Color violetAccentLight = Color(0xFFA78BFA);

  // Light theme neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFEEF2F7);
  static const Color lightBorder = Color(0xFFD5DEEA);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  // Dark theme neutrals
  static const Color darkBackground = Color(0xFF070C1A);
  static const Color darkSurface = deepNavy;
  static const Color darkSurfaceVariant = midnightSurface;
  static const Color darkBorder = Color(0xFF253252);
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFFB3C0D4);

  // Semantic feedback
  static const Color errorLight = Color(0xFFB91C1C);
  static const Color errorDark = Color(0xFFFCA5A5);
}
