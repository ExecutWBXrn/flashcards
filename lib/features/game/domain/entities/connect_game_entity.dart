import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'connect_game_entity.freezed.dart';

/// Connect game entity.
@freezed
abstract class ConnectGameEntity with _$ConnectGameEntity {
  /// Constructor of [ConnectGameEntity].
  const factory ConnectGameEntity({
    required List<CardEntity> flashcards,
    required Set<CardEntity> chunk,
    required Set<CardEntity> chunkL,
    required Set<CardEntity> chunkR,
    @Default(null) CardEntity? checkedL,
    @Default(null) CardEntity? checkedR,
    @Default(null) bool? isCorrect,
    @Default({}) Set<CardEntity> checkedChunkCards,
  }) = _ConnectGameEntity;
}
