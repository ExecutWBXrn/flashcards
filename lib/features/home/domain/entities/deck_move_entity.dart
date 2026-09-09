import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_move_entity.freezed.dart';

/// [DeckMoveEntity] that contains.
@freezed
abstract class DeckMoveEntity with _$DeckMoveEntity {
  /// Constructor of [DeckMoveEntity].
  const factory DeckMoveEntity({
    required List<DeckEntity> currentDecks, DeckMoveEntity? previousDecks,
  }) = _DeckMoveEntity;
}
