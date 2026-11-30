import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/core/router/router.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/write_game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'write_game_notifier.g.dart';

/// Write game notifier.
@riverpod
final class WriteGameNotifier extends _$WriteGameNotifier {
  @override
  WriteGameEntity build(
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

    return WriteGameEntity(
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

  /// Compares text to card.
  void check(String text) {
    if (text.trim().toLowerCase() == state.card.back.toLowerCase()) {
      if (state.isTryAgain) {
        final targetCard = state.card;

        final newChunk = Set.of(state.chunk)
          ..remove(targetCard)
          ..add(targetCard);

        state = state.copyWith(
          card: newChunk.elementAt(state.chunkIndex),
          chunk: newChunk,
          isChecked: false,
          isTryAgain: false,
        );
      } else {
        state = state.copyWith(
          chunkIndex: state.chunkIndex + 1,
          card: state.chunk.elementAt(
            state.chunkIndex + 1 >= state.chunk.length
                ? state.chunk.length - 1
                : state.chunkIndex + 1,
          ),
          checkedChunkCards: {...state.checkedChunkCards, state.card},
          isChecked: false,
        );
      }
    } else {
      state = state.copyWith(isMistake: true, isChecked: true);
    }
    _handleChunkCompletion();
  }

  /// Display correct answer.
  void display() {
    state = state.copyWith(isChecked: true, isMistake: false);
  }

  /// Try again.
  void tryAgain() {
    state = state.copyWith(
      isMistake: false,
      isChecked: false,
      isTryAgain: true,
    );
  }

  /// Mark card as correct.
  void skip() {
    if (state.isTryAgain) {
      final targetCard = state.card;

      final newChunk = Set.of(state.chunk)
        ..remove(targetCard)
        ..add(targetCard);

      state = state.copyWith(
        isTryAgain: false,
        chunk: newChunk,
        card: newChunk.elementAt(state.chunkIndex),
        isChecked: false,
        isMistake: false,
      );
    } else {
      state = state.copyWith(
        chunkIndex: state.chunkIndex + 1,
        card: state.chunk.elementAt(
          state.chunkIndex + 1 >= state.chunk.length
              ? state.chunk.length - 1
              : state.chunkIndex + 1,
        ),
        checkedChunkCards: {...state.checkedChunkCards, state.card},
        isChecked: false,
        isMistake: false,
      );
    }
    _handleChunkCompletion();
  }

  void _handleChunkCompletion() {
    final router = ref.read(routerProvider);

    if (state.checkedChunkCards.length == state.chunk.length) {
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
