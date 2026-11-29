import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'guess_entity.freezed.dart';

/// Guess entity.
@freezed
abstract class GuessEntity with _$GuessEntity {
  /// Constructor of [GuessEntity].
  const factory GuessEntity({
    required List<CardEntity> flashcards,
    required Set<CardEntity> chunk,
    required CardEntity card,
    required List<CardEntity> shuffledChunk,
    @Default(null) CardEntity? checkedCard,
    @Default(null) CardEntity? incorrectCard,
    @Default(0) int cardNumber,
    @Default(null) bool? isCorrect,
    @Default({}) Set<CardEntity> checkedChunkCards,
  }) = _GuessEntity;

  const GuessEntity._();

  @override
  String toString() {
    return 'flashcards: ${flashcards.length}, chunk: ${chunk.length}, card: '
        '${card.front} / ${card.back}, cardNumber: $cardNumber, isCorrect: '
        '$isCorrect, checkedCards: ${checkedChunkCards.length}';
  }
}
