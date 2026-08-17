import 'package:flashcards/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Theme extension for application custom colors.
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  /// Constructor.
  const AppColorsExtension({
    required this.background,
    required this.surface,
    required this.surfaceSubtle,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.primary,
    required this.primaryGlow,
    required this.accentMint,
    required this.correct,
    required this.correctSubtle,
    required this.error,
    required this.errorSubtle,
    required this.warning,
  });
  /// Dark Surfaces.
  /// Background color.
  final Color background;

  /// Surface color.
  final Color surface;

  /// Surface subtle color.
  final Color surfaceSubtle;

  /// Border color.
  final Color border;

  /// Typography.
  /// Text primary color.
  final Color textPrimary;

  /// Text secondary color.
  final Color textSecondary;

  /// Text muted color.
  final Color textMuted;

  /// Brand Accents.
  /// Primary color.
  final Color primary;

  /// Primary glow color.
  final Color primaryGlow;

  /// Accent mint color.
  final Color accentMint;

  /// States & Feedback.
  /// Correct color.
  final Color correct;

  /// Correct subtle color.
  final Color correctSubtle;

  /// Error color.
  final Color error;

  /// Error subtle color.
  final Color errorSubtle;

  /// Warning color.
  final Color warning;

  /// Dark theme preset based on [AppColors].
  static const dark = AppColorsExtension(
    background: AppColors.background,
    surface: AppColors.surface,
    surfaceSubtle: AppColors.surfaceSubtle,
    border: AppColors.border,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textMuted: AppColors.textMuted,
    primary: AppColors.primary,
    primaryGlow: AppColors.primaryGlow,
    accentMint: AppColors.accentMint,
    correct: AppColors.correct,
    correctSubtle: AppColors.correctSubtle,
    error: AppColors.error,
    errorSubtle: AppColors.errorSubtle,
    warning: AppColors.warning,
  );

  @override
  AppColorsExtension copyWith({
    Color? background,
    Color? surface,
    Color? surfaceSubtle,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? primary,
    Color? primaryGlow,
    Color? accentMint,
    Color? correct,
    Color? correctSubtle,
    Color? error,
    Color? errorSubtle,
    Color? warning,
  }) {
    return AppColorsExtension(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      primary: primary ?? this.primary,
      primaryGlow: primaryGlow ?? this.primaryGlow,
      accentMint: accentMint ?? this.accentMint,
      correct: correct ?? this.correct,
      correctSubtle: correctSubtle ?? this.correctSubtle,
      error: error ?? this.error,
      errorSubtle: errorSubtle ?? this.errorSubtle,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppColorsExtension lerp(
      covariant ThemeExtension<AppColorsExtension>? other,
      double t,
      ) {
    if (other is! AppColorsExtension) return this;

    return AppColorsExtension(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryGlow: Color.lerp(primaryGlow, other.primaryGlow, t)!,
      accentMint: Color.lerp(accentMint, other.accentMint, t)!,
      correct: Color.lerp(correct, other.correct, t)!,
      correctSubtle: Color.lerp(correctSubtle, other.correctSubtle, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSubtle: Color.lerp(errorSubtle, other.errorSubtle, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

/// Extension on [BuildContext] for easy access to [AppColorsExtension].
extension BuildContextColorsX on BuildContext {
  /// Quick access to custom theme colors.
  AppColorsExtension get colors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
