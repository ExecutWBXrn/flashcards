import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'initial_game_entity.freezed.dart';

///  Initial game entity.
@freezed
abstract class InitialGameEntity with _$InitialGameEntity {
  /// Constructor of [InitialGameEntity].
  const factory InitialGameEntity({
    required List<CardEntity> flashcards,
    required Set<CardEntity> chunk,
    @Default({}) Set<CardEntity> checkedChunkCards,
  }) = _InitialGameEntity;

  const InitialGameEntity._();

  @override
  String toString() {
    return 'flashcards: ${flashcards.length}\nchunk: ${chunk.length}\n'
        'checked cards: ${checkedChunkCards.length}';
  }
}
