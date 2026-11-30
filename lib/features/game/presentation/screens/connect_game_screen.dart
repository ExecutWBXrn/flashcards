import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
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
  const ConnectGameScreen({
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

    return Scaffold(
      appBar: AppBar(title: const Text('Connect Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final gameVal = data.value;

            final connectGameEntity = ref.watch(
              connectGameProvider(
                gameVal,
                deck: deck,
                gameDummy: gameEntity,
                gameMode: gameMode,
              ),
            );
            final connectGameNotifier = ref.read(
              connectGameProvider(
                gameVal,
                deck: deck,
                gameDummy: gameEntity,
                gameMode: gameMode,
              ).notifier,
            );

            final flashcards = connectGameEntity.flashcards;
            final chunkL = connectGameEntity.chunkL;
            final chunkR = connectGameEntity.chunkR;
            final checkedL = connectGameEntity.checkedL;
            final checkedR = connectGameEntity.checkedR;
            final isCorrect = connectGameEntity.isCorrect;
            final checkedChunkFlashcards = connectGameEntity.checkedChunkCards;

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
                                  onTap: () async {
                                    if (isCorrect == null) {
                                      await connectGameNotifier.focusCardL(
                                        card,
                                      );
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
                                  onTap: () async {
                                    if (isCorrect == null) {
                                      await connectGameNotifier.focusCardR(
                                        card,
                                      );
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
