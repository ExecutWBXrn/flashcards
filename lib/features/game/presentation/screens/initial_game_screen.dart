import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/features/game/presentation/notifiers/initial_game_notifier.dart';
import 'package:flashcards/features/game/presentation/widgets/widgets.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game screen that introduce cards to the user.
class InitialGameScreen extends HookConsumerWidget {
  /// Constructor of [InitialGameScreen].
  const InitialGameScreen({
    required this.gameMode,
    required this.deck,
    super.key,
    this.gameEntity,
  });

  /// Deck that user dealing with.
  final DeckEntity deck;

  /// If flashcards already fetched won't make extra request to db.
  final GameEntity? gameEntity;

  /// Game mode
  final GameModeEnum gameMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      gameNotifierProvider(deck, gameEntity: gameEntity, gameMode: gameMode),
      (prev, next) {
        if (next is AsyncData) {
          next.mapOrNull(
            data: (data) {
              if (data.value.flashcards.isEmpty) {
                if (context.canPop()) {
                  context.pop();
                }
              }
            },
          );
        }
      },
    );

    final gameAsync = ref.watch(
      gameNotifierProvider(deck, gameEntity: gameEntity, gameMode: gameMode),
    );

    final pageController = usePageController(viewportFraction: 0.9);

    return Scaffold(
      appBar: AppBar(title: const Text('Initial Game'), centerTitle: true),
      body: SafeArea(
        child: gameAsync.map(
          data: (data) {
            final initGameEntity = ref.watch(
              initialGameNotifierProvider(data.value),
            );
            final initGameEntityNotifier = ref.read(
              initialGameNotifierProvider(data.value).notifier,
            );
            final flashcards = initGameEntity.flashcards;
            final chunk = initGameEntity.chunk;
            final checkedChunkFlashcards = initGameEntity.checkedChunkCards;

            return Column(
              children: [
                Text(
                  flashcards.isNotEmpty
                      ? '${((checkedChunkFlashcards.length * 100) / chunk.length).round()}%'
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
                          : checkedChunkFlashcards.length / flashcards.length,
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
                  child: PageView.builder(
                    itemCount: chunk.length + 1,
                    controller: pageController,
                    onPageChanged: (pg) {
                      if (pg < chunk.length) {
                        initGameEntityNotifier.checkedCard(chunk.elementAt(pg));
                      } else {
                        context.pushReplacement(
                          '/game/connect',
                          extra: [deck, data.value],
                        );
                      }
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Column(
                          children: chunk.length <= index
                              ? const [
                                  CardWidget(text: ''),
                                  CardWidget(text: ''),
                                ]
                              : [
                                  CardWidget(text: chunk.elementAt(index).back),
                                  CardWidget(
                                    text: chunk.elementAt(index).front,
                                  ),
                                ],
                        ),
                      );
                    },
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
