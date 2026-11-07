import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/connect_game_entity.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connect_game_notifier.g.dart';

/// Connect game notifier.
@riverpod
final class ConnectGameNotifier extends _$ConnectGameNotifier {
  @override
  ConnectGameEntity build(GameEntity game) {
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
  }

  /// Focusing right card.
  void focusCardR(CardEntity card) {
    state = state.copyWith(checkedR: card);
  }

  /// Checks or left and right cards.
  Future<void> check({int milliseconds = 300}) async {
    if (state.checkedL == null || state.checkedR == null) return;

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
  }
}
