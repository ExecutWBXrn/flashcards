import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/core/router/router.dart';
import 'package:flashcards/features/game/domain/entities/connect_game_entity.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connect_game_notifier.g.dart';

/// Connect game notifier.
@riverpod
final class ConnectGameNotifier extends _$ConnectGameNotifier {
  @override
  ConnectGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) {
    final flashcardsList = game.flashcards.isNotEmpty
        ? (game.flashcards.toList()
            ..sort((a, b) => a.repetitions.compareTo(b.repetitions)))
        : <CardEntity>[];

    final chunk = flashcardsList.sublist(
      game.currentCycle * GameConstants.gameMaxChunk,
      flashcardsList.length >
              (game.currentCycle + 1) * GameConstants.gameMaxChunk
          ? (game.currentCycle + 1) * GameConstants.gameMaxChunk
          : flashcardsList.length,
    )..shuffle();

    return ConnectGameEntity(
      flashcards: flashcardsList,
      chunk: chunk.toSet(),
      chunkL: chunk.toSet(),
      chunkR: Set.of(chunk..shuffle()),
    );
  }

  /// Focusing left card.
  void focusCardL(CardEntity card) {
    state = state.copyWith(checkedL: card);

    check();
  }

  /// Focusing right card.
  void focusCardR(CardEntity card) {
    state = state.copyWith(checkedR: card);

    check();
  }

  /// Checks or left and right cards.
  Future<void> check({int milliseconds = 300}) async {
    if (state.checkedL == null ||
        state.checkedR == null ||
        state.isCorrect != null) {
      return;
    }

    final isCorrect = state.checkedR == state.checkedL;

    state = state.copyWith(isCorrect: isCorrect);

    await Future<void>.delayed(Duration(milliseconds: milliseconds));

    state = state.copyWith(
      checkedL: null,
      checkedR: null,
      isCorrect: null,
      checkedChunkCards: isCorrect
          ? {...state.checkedChunkCards, state.checkedL!}
          : {...state.checkedChunkCards},
    );

    _handleChunkCompletion();
  }

  void _handleChunkCompletion() {
    final router = ref.read(routerProvider);

    if (state.checkedChunkCards.length == state.chunk.length) {
      if (game.gameMode == GameModeEnum.learning) {
        router.pushReplacement('/game/guess', extra: [game.deck, game]);
      } else {
        if (game.cycles <= game.currentCycle) {
          if (router.canPop()) {
            router.pop();
          }
        } else {
          ref
              .read(
                gameNotifierProvider(
                  deck,
                  gameEntity: gameDummy,
                  gameMode: gameMode,
                ).notifier,
              )
              .cycleUp();
        }
      }
    }
  }
}
