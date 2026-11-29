import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'write_game_entity.freezed.dart';

/// Write game entity.
@freezed
abstract class WriteGameEntity with _$WriteGameEntity {
  /// Constructor of [WriteGameEntity].
  const factory WriteGameEntity({
    required List<CardEntity> flashcards,
    required Set<CardEntity> chunk,
    required CardEntity card,
    @Default(false) bool isMistake,
    @Default(false) bool isChecked,
    @Default(false) bool isTryAgain,
    @Default(0) int chunkIndex,
    @Default({}) Set<CardEntity> checkedChunkCards,
  }) = _WriteGameEntity;
}
