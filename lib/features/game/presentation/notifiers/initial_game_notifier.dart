import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/initial_game_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'initial_game_notifier.g.dart';

/// Initial game notifier.
@riverpod
final class InitialGameNotifier extends _$InitialGameNotifier {
  @override
  InitialGameEntity build(GameEntity game) {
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

    final initialGameEntity = InitialGameEntity(
      flashcards: flashcardsList,
      chunk: chunk.toSet(),
      checkedChunkCards: flashcardsList.isNotEmpty
          ? {flashcardsList.first}
          : {},
    );

    return initialGameEntity;
  }

  /// Card that was checked by user.
  void checkedCard(CardEntity card) {
    if (!state.checkedChunkCards.contains(card)) {
      state = state.copyWith(
        checkedChunkCards: {...state.checkedChunkCards, card},
      );
    }
  }
}
