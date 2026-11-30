import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'game_notifier.g.dart';

/// Game notifier state.
@riverpod
final class GameNotifier extends _$GameNotifier {
  @override
  Future<GameEntity> build(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  }) async {
    if (gameEntity != null) {
      return gameEntity;
    }

    final result = await ref.read(fetchFlashcardsUseCaseProvider)(
      deck,
      gameMode,
    );

    return await result.fold(
      (error) {
        throw error;
      },
      (data) {
        final gameEntity = GameEntity(
          deck: deck,
          flashcards: data.toSet(),
          cycles: (data.length / GameConstants.gameMaxChunk).floor(),
          gameMode: gameMode,
        );

        return gameEntity;
      },
    );
  }

  /// Increases cycle on 1.
  void cycleUp(List<CardEntity> cards) {
    final newState = state.mapOrNull(
      data: (data) {

        switch (data.value.gameMode) {
          case GameModeEnum.learning:
            debugPrint('learning');
          case GameModeEnum.repeating:
            debugPrint('repeating');
          case GameModeEnum.studied:
            debugPrint('studied');
          case GameModeEnum.problematic:
            debugPrint('problematic');
        }

        return data.value.copyWith(currentCycle: data.value.currentCycle + 1);
      },
    );
    if (newState != null) {
      state = AsyncData(newState);
    }
  }
}
