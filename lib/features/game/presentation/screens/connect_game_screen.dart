import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/presentation/notifiers/connect_game_notifier.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/features/game/presentation/widgets/card_widget.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen of game that connects flashcards.
class ConnectGameScreen extends HookConsumerWidget {
  /// Constructor of [ConnectGameScreen].
  const ConnectGameScreen({required this.deck, super.key, this.gameEntity});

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
      appBar: AppBar(title: const Text('Connect Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final connectGameEntity = ref.watch(
              ConnectGameNotifierProvider(gameVal),
            );
            final connectGameNotifier = ref.read(
              ConnectGameNotifierProvider(gameVal).notifier,
            );

            final flashcards = connectGameEntity.flashcards;
            final chunkL = connectGameEntity.chunkL;
            final chunkR = connectGameEntity.chunkR;
            final checkedL = connectGameEntity.checkedL;
            final checkedR = connectGameEntity.checkedR;
            final isCorrect = connectGameEntity.isCorrect;
            final checkedChunkFlashcards = connectGameEntity.checkedChunkCards;

            ref.listen(ConnectGameNotifierProvider(gameVal), (prev, next) {
              if (next.checkedL != null &&
                  next.checkedR != null &&
                  next.isCorrect == null) {
                connectGameNotifier.check();
              }
              if (next.checkedChunkCards.length == next.chunk.length) {
                if (gameEntity != null) {
                  context.pushReplacement(
                    '/game/guess',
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
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (final card in chunkL) ...[
                              if (!checkedChunkFlashcards.contains(card)) ...[
                                CardWidget(
                                  text: card.back,
                                  color: card == checkedL
                                      ? isCorrect == null
                                            ? Colors.white10
                                            : null
                                      : null,
                                  isCorrect: card == checkedL
                                      ? isCorrect
                                      : null,
                                  onTap: () {
                                    if (isCorrect == null) {
                                      connectGameNotifier.focusCardL(card);
                                    }
                                  },
                                ),
                              ] else
                                const Expanded(child: SizedBox()),
                            ],
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (final card in chunkR) ...[
                              if (!checkedChunkFlashcards.contains(card)) ...[
                                CardWidget(
                                  text: card.front,
                                  color: card == checkedR
                                      ? isCorrect == null
                                            ? Colors.white10
                                            : null
                                      : null,
                                  isCorrect: card == checkedR
                                      ? isCorrect
                                      : null,
                                  onTap: () {
                                    if (isCorrect == null) {
                                      connectGameNotifier.focusCardR(card);
                                    }
                                  },
                                ),
                              ] else
                                const Expanded(child: SizedBox()),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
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
