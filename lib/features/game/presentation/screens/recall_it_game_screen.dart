import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/features/game/presentation/notifiers/recall_game_notifier.dart';
import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game where user recalls flashcards.
class RecallItGameScreen extends HookConsumerWidget {
  /// Constructor of [RecallItGameScreen].
  const RecallItGameScreen({required this.deck, super.key, this.gameEntity});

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

    return Scaffold(
      appBar: AppBar(title: const Text('Recall Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final recallGameEntity = ref.watch(
              RecallGameNotifierProvider(gameVal),
            );
            final recallGameNotifier = ref.read(
              RecallGameNotifierProvider(gameVal).notifier,
            );

            ref.listen(RecallGameNotifierProvider(gameVal), (prev, next) {
              if (next.checkedChunkCards.length == next.chunk.length) {
                if (gameEntity != null) {
                  context.pushReplacement(
                    '/game/write',
                    extra: [deck, gameVal],
                  );
                } else {
                  if (gameVal.cycles <= gameVal.currentCycle) {
                    if (context.canPop()) {
                      context.pop();
                    }
                  } else {
                    gameNotifier.cycleUp();
                  }
                }
              }
            });

            final flashcards = recallGameEntity.flashcards;
            final chunk = recallGameEntity.chunk;
            final card = recallGameEntity.card;
            final isBlur = recallGameEntity.isBlur;
            final checkedChunkFlashcards = recallGameEntity.checkedChunkCards;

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
                CardWidget(text: card.back),
                CardWidget(text: card.front, isBlur: isBlur),
                if (isBlur)
                  ElevatedButton(
                    onPressed: recallGameNotifier.blurToFalse,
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
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          // TODO(repeat): force to repeat word in the end of list.
                        },
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Repeat',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: recallGameNotifier.nextChunkIndex,
                        style: const ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(Size(150, 24)),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          ),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 15),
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
