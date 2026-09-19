import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game where user recalls flashcards.
class RecallItGameScreen extends HookConsumerWidget {
  /// Constructor of [RecallItGameScreen].
  const RecallItGameScreen({super.key});

  static const String backCard = 'Hello';
  static const String frontCard = 'Привіт';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guess Game'), centerTitle: true),
      body: SafeArea(
        child: Column(
          children: [
            const Text('2/5'),
            Padding(
              padding: const EdgeInsetsGeometry.symmetric(
                vertical: 5,
                horizontal: 15,
              ),
              child: LinearProgressIndicator(
                value: 0.4,
                borderRadius: BorderRadius.circular(15),
                backgroundColor: Colors.deepPurple,
                color: Colors.yellow,
              ),
            ),
            const CardWidget(text: backCard),
            const CardWidget(text: frontCard, isBlur: true,),
            ElevatedButton(
              onPressed: () {},
              style: const ButtonStyle(
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(vertical: 5, horizontal: 40),
                ),
              ),
              child: const Text('Display it', style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ),
    );
  }
}
