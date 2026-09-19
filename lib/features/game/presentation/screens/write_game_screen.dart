import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game where user writes flashcards.
class WriteGameScreen extends HookConsumerWidget {
  /// Constructor of [WriteGameScreen].
  const WriteGameScreen({super.key});

  static const String backCard = 'Hello';
  static const String frontCard = 'Привіт';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Write Game'), centerTitle: true),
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
            const CardWidget(text: frontCard),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(color: Colors.white24, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextFormField(
                  autofocus: true,
                  textAlign: TextAlign.center,
                  maxLines: int.tryParse(double.infinity.toString()) ,
                ),
              ),
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: const ButtonStyle(
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: 5, horizontal: 40),
                    ),
                  ),
                  child: const Text(
                    'Display it',
                    style: TextStyle(fontSize: 24),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: const ButtonStyle(
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: 5, horizontal: 40),
                    ),
                  ),
                  child: const Text('Check it', style: TextStyle(fontSize: 24)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
