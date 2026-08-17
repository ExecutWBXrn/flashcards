import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vector_graphics/vector_graphics.dart';

/// Auth screen.
class AuthScreen extends HookConsumerWidget {
  /// Constructor.
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userNotifier = ref.read(authNotifierProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 30,
            vertical: 20,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 30,
                children: [
                  Text(
                    'Вхід',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: context.colors.primary,
                    ),
                  ),
                  const Text(
                    'Створіть акаунт для синхронізації між девайсами і зберігання даних',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const VectorGraphic(
                loader: AssetBytesLoader('assets/vec/login/main.vec'),
              ),
              ElevatedButton(
                style: const ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                  ),
                ),
                onPressed: userNotifier.signInWithGoogle,
                child: const Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.corporate_fare, size: 24),
                    Text('Google', style: TextStyle(fontSize: 24)),
                  ],
                ),
              ),
              const Text(
                'Продовжуючи ви погоджуєтесь з нашою політикою приватності та термінами використання',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
