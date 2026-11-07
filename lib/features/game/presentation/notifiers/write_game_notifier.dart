import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/write_game_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'write_game_notifier.g.dart';

/// Write game notifier.
@riverpod
final class WriteGameNotifier extends _$WriteGameNotifier {
  @override
  WriteGameEntity build(GameEntity game) {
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
    if (text.trim() == state.card.back) {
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
    } else {
      state = state.copyWith(isMistake: true, isChecked: true);
    }
  }

  /// Display correct answer.
  void display() {
    state = state.copyWith(isChecked: true, isMistake: false);
  }

  /// Try again.
  void tryAgain() {
    state = state.copyWith(isMistake: false, isChecked: false);
  }

  /// Mark card as correct.
  void skip() {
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
}
