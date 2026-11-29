import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_entity.freezed.dart';

/// Game entity
@freezed
abstract class GameEntity with _$GameEntity {
  /// Constructor of [GameEntity].
  const factory GameEntity({
    required DeckEntity deck,
    required Set<CardEntity> flashcards,
    required int cycles,
    required GameModeEnum gameMode,
    @Default(0) int currentCycle,
  }) = _GameEntity;

  const GameEntity._();

  @override
  String toString() {
    return 'Deck: ${deck.id}, flashcards: ${flashcards.length}, cycles: $cycles'
        ',currentCycle: $currentCycle, gameMode: $gameMode';
  }
}
