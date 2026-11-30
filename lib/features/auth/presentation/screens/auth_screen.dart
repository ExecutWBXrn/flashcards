import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/shared/presentation/alerts/alerts.dart';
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
    ref.listen(authProvider, (prev, next) async {
      if (next.isLoading && !(prev?.isLoading ?? false)) {
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => const LoadingAlert(),
        );
      }

      if ((prev?.isLoading ?? false) && !next.isLoading) {
        if (context.mounted &&
            Navigator.of(context, rootNavigator: true).canPop()) {
          Navigator.of(context, rootNavigator: true).pop();
        }
      }

      if (next.hasError && !next.isLoading) {
        if (!context.mounted) return;
        await showDialog<void>(
          context: context,
          builder: (context) => FailureAlert(error: next.error!),
        );
      }
    });

    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Top text of sign in screen.
              _TopTextWidget(),

              /// Vector medium image.
              VectorGraphic(
                loader: AssetBytesLoader('assets/vec/login/main.vec'),
              ),

              /// Google sign in button.
              GoogleSignInButton(),

              /// Lower text.
              Text(
                'By proceeding, you accept our Privacy Policy and Terms of Use',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Button that sign in user with google via [AuthNotifier].
class GoogleSignInButton extends ConsumerWidget {
  /// Constructor of [GoogleSignInButton].
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userNotifier = ref.read(authProvider.notifier);

    return ElevatedButton(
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
    );
  }
}

class _TopTextWidget extends StatelessWidget {
  const _TopTextWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30,
      children: [
        Text(
          'Login',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: context.colors.primary,
          ),
        ),
        const Text(
          'Create an account to sync between devices and back up your data',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
