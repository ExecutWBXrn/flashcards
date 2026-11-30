import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/core/router/router.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/recall_game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recall_game_notifier.g.dart';

/// Connect game notifier.
@riverpod
final class RecallGameNotifier extends _$RecallGameNotifier {
  @override
  RecallGameEntity build(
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

    return RecallGameEntity(
      flashcards: flashcardsList,
      chunk: chunk.toSet(),
      card:
          chunk.firstOrNull ??
          CardEntity(
            id: '',
            deckId: '',
            userId: '',
            front: '',
            back: '',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
    );
  }

  /// Move forward
  Future<void> nextChunkIndex() async {
    state = state.copyWith(
      chunkIndex: state.chunkIndex + 1,
      card: state.chunk.elementAt(
        state.chunkIndex + 1 >= state.chunk.length ? 0 : state.chunkIndex + 1,
      ),
      isBlur: true,
      checkedChunkCards: {
        ...state.checkedChunkCards,
        state.chunk.elementAt(state.chunkIndex),
      },
    );
    await _handleChunkCompletion();
  }

  /// Move current word in the end of set.
  void repeat() {
    final targetCard = state.card;

    state = state.copyWith(
      chunk: Set.of(state.chunk)
        ..remove(targetCard)
        ..add(targetCard),
      card: state.chunk.elementAt(
        state.chunkIndex + 1 >= state.chunk.length ? 0 : state.chunkIndex + 1,
      ),
      isBlur: true,
    );
  }

  /// Turn to true isBlur.
  void blurToTrue() {
    state = state.copyWith(isBlur: true);
  }

  /// Turn to false isBlur.
  void blurToFalse() {
    state = state.copyWith(isBlur: false);
  }

  Future<void> _handleChunkCompletion() async {
    final router = ref.read(routerProvider);

    if (state.checkedChunkCards.length == state.chunk.length) {
      if (game.gameMode == GameModeEnum.learning) {
        await router.pushReplacement('/game/write', extra: [game.deck, game]);
      } else {
        if (game.cycles <= game.currentCycle) {
          if (router.canPop()) {
            router.pop();
          }
        } else {
          ref
              .read(
            gameProvider(
                  deck,
                  gameEntity: gameDummy,
                  gameMode: gameMode,
                ).notifier,
              )
              .cycleUp(List.of(state.chunk));
        }
      }
    }
  }
}
