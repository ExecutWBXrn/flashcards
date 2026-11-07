import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/features/game/presentation/notifiers/guess_game_notifier.dart';
import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game that guesses flashcards.
class GuessGameScreen extends HookConsumerWidget {
  /// Constructor of [GuessGameScreen].
  const GuessGameScreen({required this.deck, super.key, this.gameEntity});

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
      appBar: AppBar(title: const Text('Guess Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final guessGameEntity = ref.watch(
              guessGameNotifierProvider(data.value),
            );
            final guessGameNotifier = ref.read(
              guessGameNotifierProvider(data.value).notifier,
            );

            ref.listen(guessGameNotifierProvider(data.value), (prev, next) {
              if (next.checkedChunkCards.length >= next.chunk.length) {
                if (gameEntity != null) {
                  context.pushReplacement(
                    '/game/recall',
                    extra: [deck, data.value],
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

            final flashcards = guessGameEntity.flashcards;
            final chunk = guessGameEntity.chunk;
            final card = guessGameEntity.card;
            final shuffledChunk = guessGameEntity.shuffledChunk;
            final checkedChunkFlashcards = guessGameEntity.checkedChunkCards;
            final isCorrect = guessGameEntity.isCorrect;
            final checkedCard = guessGameEntity.checkedCard;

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
                CardWidget(text: card.back, flex: 3),
                ...[
                  for (final i in shuffledChunk)
                    CardWidget(
                      text: i.front,
                      onTap: () {
                        guessGameNotifier.check(i);
                      },
                      isCorrect: checkedCard == i ? isCorrect : null,
                    ),
                ],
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
