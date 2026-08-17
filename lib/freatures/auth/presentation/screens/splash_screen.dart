import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Splash screen of an application.
class SplashScreen extends ConsumerWidget {
  /// Constructor.
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Text(
          'FLASHCARDS',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            color: context.colors.primaryGlow
          ),
        ),
      ),
    );
  }
}
