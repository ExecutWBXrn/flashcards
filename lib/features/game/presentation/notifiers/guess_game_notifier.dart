import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/guess_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guess_game_notifier.g.dart';

/// Guess game notifier.
@riverpod
final class GuessGameNotifier extends _$GuessGameNotifier {
  @override
  GuessEntity build(GameEntity game) {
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

    return GuessEntity(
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
      shuffledChunk: List.of(chunk)..shuffle(),
    );
  }

  /// Checks chosen card with chunk.
  Future<void> check(CardEntity card, {int milliseconds = 400}) async {
    if (state.card == card) {
      state = state.copyWith(
        isCorrect: true,
        checkedCard: card,
        cardNumber: state.cardNumber + 1,
        checkedChunkCards: {...state.checkedChunkCards, card},
      );
    } else {
      state = state.copyWith(isCorrect: false, checkedCard: card);
    }

    await Future<void>.delayed(Duration(milliseconds: milliseconds));

    var newState = state.copyWith(isCorrect: null, checkedCard: null);

    if (state.card == card && newState.cardNumber < newState.chunk.length) {
      newState = newState.copyWith(
        card: newState.chunk.elementAt(newState.cardNumber),
      );
    }

    state = newState;
  }
}
