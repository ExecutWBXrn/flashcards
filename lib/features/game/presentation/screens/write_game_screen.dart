import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/features/game/presentation/notifiers/write_game_notifier.dart';
import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game where user writes flashcards.
class WriteGameScreen extends HookConsumerWidget {
  /// Constructor of [WriteGameScreen].
  const WriteGameScreen({
    required this.gameMode,
    required this.deck,
    super.key,
    this.gameEntity,
  });

  /// Deck that user dealing with.
  final DeckEntity deck;

  /// If flashcards already fetched won't make extra request to db.
  final GameEntity? gameEntity;

  /// Game mode enum.
  final GameModeEnum gameMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(gameProvider(deck, gameEntity: gameEntity, gameMode: gameMode), (
      prev,
      next,
    ) {
      if (next is AsyncData) {
        next.mapOrNull(
          data: (data) {
            if (data.value.flashcards.isEmpty ||
                data.value.currentCycle * GameConstants.gameMaxChunk ==
                    data.value.flashcards.length) {
              if (context.canPop()) {
                context.pop();
              }
            }
          },
        );
      }
    });

    final gameAsync = ref.watch(
      gameProvider(deck, gameEntity: gameEntity, gameMode: gameMode),
    );

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final textController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Write Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final writeGameEntity = ref.watch(
              writeGameProvider(
                gameVal,
                deck: deck,
                gameDummy: gameEntity,
                gameMode: gameMode,
              ),
            );
            final writeGameNotifier = ref.read(
              writeGameProvider(
                gameVal,
                deck: deck,
                gameDummy: gameEntity,
                gameMode: gameMode,
              ).notifier,
            );

            final flashcards = writeGameEntity.flashcards;
            final card = writeGameEntity.card;
            final checkedChunkFlashcards = writeGameEntity.checkedChunkCards;
            final isChecked = writeGameEntity.isChecked;

            final percentage =
                ((((gameVal.currentCycle * GameConstants.gameMaxChunk) +
                                checkedChunkFlashcards.length) *
                            100) /
                        flashcards.length)
                    .round();

            return Column(
              children: [
                Text(flashcards.isNotEmpty ? '$percentage%' : ''),
                Padding(
                  padding: const EdgeInsetsGeometry.symmetric(
                    vertical: 5,
                    horizontal: 15,
                  ),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: flashcards.isEmpty
                          ? 0.0
                          : ((gameVal.currentCycle *
                                        GameConstants.gameMaxChunk) +
                                    checkedChunkFlashcards.length) /
                                flashcards.length,
                    ),
                    duration: const Duration(milliseconds: 200),
                    builder: (context, animatedValue, child) {
                      return LinearProgressIndicator(
                        value: animatedValue,
                        borderRadius: BorderRadius.circular(15),
                        backgroundColor: Colors.deepPurple,
                        color: Colors.yellow,
                      );
                    },
                  ),
                ),
                CardWidget(text: card.front),
                if (isChecked)
                  CardWidget(
                    text: textController.text.trim(),
                    correctWord: card.back,
                  )
                else
                  Expanded(
                    child: Form(
                      key: formKey,
                      child: Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.all(5),
                        padding: const EdgeInsetsGeometry.symmetric(
                          horizontal: 10,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(color: Colors.white24, width: 2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: TextFormField(
                          controller: textController,
                          autofocus: true,
                          textAlign: TextAlign.center,
                          maxLines: int.tryParse(double.infinity.toString()),
                        ),
                      ),
                    ),
                  ),
                if (isChecked)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          writeGameNotifier.skip();
                          textController.clear();
                        },
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: writeGameNotifier.tryAgain,
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Try again',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: writeGameNotifier.display,
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Display',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          writeGameNotifier.check(textController.text);
                          textController.clear();
                        },
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Check',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ],
                  ),
              ],
            );
          },
          error: (error) => FailureAlert(error: error),
          loading: (loading) => const LoadingAlert(),
        ),
      ),
    );
  }
}
