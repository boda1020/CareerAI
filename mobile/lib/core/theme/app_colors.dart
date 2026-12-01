import 'package:flutter/material.dart';

class AppColors {
  // Deep Brand Colors for High Contrast
  static const Color primary = Color(0xFF2563EB); // Royal Blue
  static const Color secondary = Color(0xFF3B82F6); // Lighter Blue
  static const Color primaryDark = Color(0xFF1E40AF); // Navy
  static const Color primaryLight = Color(0xFFEFF6FF);

  // High-Contrast Text
  static const Color textPrimary = Color(0xFF111827); // Deep Charcoal (Heading)
  static const Color textSecondary = Color(0xFF374151); // Dark Slate (Sub-heading)
  static const Color textLight = Color(0xFF6B7280); // Accessible Grey

  // Background & Surfaces
  static const Color background = Color(0xFFF9FAFB);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE5E7EB);

  // Status
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Old Greys (Restored for compatibility)
  static const Color grey50 = Color(0xFFF8FAFC);
  static const Color grey100 = Color(0xFFF1F5F9);
  static const Color grey200 = Color(0xFFE2E8F0);

  static const List<Color> primaryGradient = [Color(0xFF1E3A8A), Color(0xFF2563EB)];
}
