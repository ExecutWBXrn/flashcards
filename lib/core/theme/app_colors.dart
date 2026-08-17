import 'package:flutter/material.dart';

/// Main colors of an application.
abstract class AppColors {
  /// Dark Surfaces.
  /// Background color.
  static const background = Color(0xFF0D0E12);
  /// Surface color.
  static const surface = Color(0xFF16181E);
  /// Surface subtle color.
  static const surfaceSubtle = Color(0xFF20232B);
  /// Border color.
  static const border = Color(0xFF2C303E);

  /// Typography.
  /// Text primary color.
  static const textPrimary = Color(0xFFF3F4F6);
  /// Text secondary color.
  static const textSecondary = Color(0xFF9CA3AF);
  /// Text muted color.
  static const textMuted = Color(0xFF6B7280);

  /// Brand Accents.
  /// Primary color.
  static const primary = Color(0xFF635BFF);
  /// Primary glow color.
  static const primaryGlow = Color(0xFF818CF8);
  /// Accent mint color.
  static const accentMint = Color(0xFF00E599);

  /// States & Feedback.
  /// Correct color.
  static const correct = Color(0xFF10B981);
  /// Correct subtle color.
  static const correctSubtle = Color(0x3310B981); // 20% opacity

  /// Error color
  static const error = Color(0xFFF43F5E);
  /// Error subtle color.
  static const errorSubtle = Color(0x33F43F5E); // 20% opacity

  /// Warning color.
  static const warning = Color(0xFFF59E0B);
}
