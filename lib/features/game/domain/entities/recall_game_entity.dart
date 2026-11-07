import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recall_game_entity.freezed.dart';

/// Recall game entity.
@freezed
abstract class RecallGameEntity with _$RecallGameEntity {
  /// Constructor of [RecallGameEntity].
  const factory RecallGameEntity({
    required List<CardEntity> flashcards,
    required Set<CardEntity> chunk,
    required CardEntity card,
    @Default(true) bool isBlur,
    @Default(0) int chunkIndex,
    @Default({}) Set<CardEntity> checkedChunkCards,
  }) = _RecallGameEntity;
}
