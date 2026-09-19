import 'package:flashcards/shared/data/states/flashcard_states.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'flashcard_entity.freezed.dart';

/// Flashcard entity.
@freezed
abstract class CardEntity with _$CardEntity {
  /// Constructor of [CardEntity].
  const factory CardEntity({
    required String id,
    required String deckId,
    required String userId,
    required String front,
    required String back,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? hint,
    String? imageUrl,
    String? audioUrl,
    @Default(FlashcardState.isNew) FlashcardState state,
    @Default(0) int repetitions,
    @Default(1) int interval,
    @Default(2.5) double easeFactor,
    @Default([]) List<String> parentIds,
    DateTime? nextReviewAt,
    DateTime? lastReviewedAt,
  }) = _CardEntity;
}
