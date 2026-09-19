import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game that connects flashcards.
class ConnectGameScreen extends HookConsumerWidget {
  /// Constructor of [ConnectGameScreen].
  const ConnectGameScreen({super.key});

  static const String backCard = 'Hello';
  static const String frontCard = 'Привіт';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connect Game'), centerTitle: true),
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
            const Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CardWidget(text: backCard),
                        Expanded(child: SizedBox()),
                        CardWidget(text: backCard),
                        CardWidget(text: backCard),
                        Expanded(child: SizedBox()),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CardWidget(text: frontCard),
                        Expanded(child: SizedBox()),
                        Expanded(child: SizedBox()),
                        CardWidget(text: frontCard),
                        CardWidget(text: frontCard),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}