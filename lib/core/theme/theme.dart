import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme.g.dart';

/// Main theme of an application.
@riverpod
ThemeData theme(Ref ref) {
  final baseTextTheme = ThemeData.dark().textTheme;

  return ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.textPrimary,
      onPrimary: AppColors.primaryGlow,
      secondary: AppColors.textSecondary,
      onSecondary: AppColors.textMuted,
      error: AppColors.error,
      onError: AppColors.errorSubtle,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    ),
    textTheme: GoogleFonts.onestTextTheme(baseTextTheme).copyWith(
      displayLarge: GoogleFonts.unbounded(
        textStyle: baseTextTheme.displayLarge,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: GoogleFonts.unbounded(
        textStyle: baseTextTheme.headlineMedium,
        fontWeight: FontWeight.w700,
      ),
    ),
    extensions: const [
      AppColorsExtension.dark,
    ]
  );
}
