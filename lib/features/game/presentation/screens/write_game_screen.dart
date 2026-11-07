import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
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
  const WriteGameScreen({required this.deck, super.key, this.gameEntity});

  /// Deck that user dealing with.
  final DeckEntity deck;

  /// If flashcards already fetched won't make extra request to db.
  final GameEntity? gameEntity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameAsync = ref.watch(
      gameNotifierProvider(deck, gameEntity: gameEntity),
    );
    final gameNotifier = ref.read(
      gameNotifierProvider(deck, gameEntity: gameEntity).notifier,
    );

    ref.listen(gameNotifierProvider(deck, gameEntity: gameEntity), (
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

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final textController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Write Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final writeGameEntity = ref.watch(
              writeGameNotifierProvider(gameVal),
            );
            final writeGameNotifier = ref.read(
              writeGameNotifierProvider(gameVal).notifier,
            );

            ref.listen(writeGameNotifierProvider(gameVal), (prev, next) {
              if (prev?.checkedChunkCards.length !=
                  next.checkedChunkCards.length) {
                textController.clear();
              }
              if (next.checkedChunkCards.length == next.chunk.length) {
                if (gameVal.cycles <= gameVal.currentCycle) {
                  if (context.canPop()) {
                    context.pop();
                  }
                } else {
                  gameNotifier.cycleUp();
                }
              }
            });

            final flashcards = writeGameEntity.flashcards;
            final chunk = writeGameEntity.chunk;
            final card = writeGameEntity.card;
            final checkedChunkFlashcards = writeGameEntity.checkedChunkCards;
            final isChecked = writeGameEntity.isChecked;
            final isMistake = writeGameEntity.isMistake;

            return Column(
              children: [
                Text(
                  flashcards.isNotEmpty
                      ? '${((((gameVal.currentCycle * GameConstants.gameMaxChunk) + checkedChunkFlashcards.length) * 100) / flashcards.length).round()}%'
                      : '',
                ),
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
                    correctWord: isMistake ? card.back : null,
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
                        onPressed: writeGameNotifier.skip,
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
