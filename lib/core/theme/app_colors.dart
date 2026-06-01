import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary palette
  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryDark = Color(0xFFFF8A5C);
  static const Color secondary = Color(0xFF2EC4B6);
  static const Color secondaryDark = Color(0xFF4DDCCF);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);

  // Surfaces
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color surfaceVariantLight = Color(0xFFF5F5F5);
  static const Color surfaceVariantDark = Color(0xFF2C2C2C);

  // Semantic
  static const Color error = Color(0xFFE74C3C);
  static const Color errorDark = Color(0xFFFF6B6B);
  static const Color success = Color(0xFF27AE60);
  static const Color successDark = Color(0xFF4ADE80);

  // Text
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onBackgroundLight = Color(0xFF1A1A1A);
  static const Color onBackgroundDark = Color(0xFFE5E5E5);
  static const Color onSurfaceLight = Color(0xFF333333);
  static const Color onSurfaceDark = Color(0xFFD4D4D4);

  // Outline
  static const Color outlineLight = Color(0xFFE0E0E0);
  static const Color outlineDark = Color(0xFF404040);

  // Shimmer
  static const Color shimmerLight = Color(0xFFEEEEEE);
  static const Color shimmerDark = Color(0xFF333333);

  // Rating star
  static const Color ratingStar = Color(0xFFFFC107);
}
