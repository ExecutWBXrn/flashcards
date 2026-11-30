import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme.g.dart';

/// Main theme of an application.
@riverpod
ThemeData theme(Ref ref) {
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
    extensions: const [
      AppColorsExtension.dark,
    ]
  );
}
