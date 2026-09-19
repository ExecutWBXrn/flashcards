import 'package:flashcards/shared/data/converters/timestamp_convertor.dart';
import 'package:flashcards/shared/data/states/flashcard_states.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'flashcard_model.freezed.dart';

part 'flashcard_model.g.dart';

/// Flashcard model.
@freezed
abstract class CardModel with _$CardModel {
  /// Constructor of [CardModel].
  const factory CardModel({
    required String id,
    required String deckId,
    required String userId,
    required String front,
    required String back,
    @TimestampConverter() required DateTime createdAt,
    @TimestampConverter() required DateTime updatedAt,
    String? hint,
    String? imageUrl,
    String? audioUrl,
    @Default(FlashcardState.isNew) FlashcardState state,
    @Default(0) int repetitions,
    @Default(1) int interval,
    @Default(2.5) double easeFactor,
    @Default([]) List<String> parentIds,
    @TimestampConverter() DateTime? nextReviewAt,
    @TimestampConverter() DateTime? lastReviewedAt,
  }) = _CardModel;

  /// From json method.
  factory CardModel.fromJson(Map<String, dynamic> json) =>
      _$CardModelFromJson(json);

  /// From entity method.
  factory CardModel.fromEntity(CardEntity entity) => CardModel(
    id: entity.id,
    deckId: entity.deckId,
    userId: entity.userId,
    front: entity.front,
    back: entity.back,
    createdAt: entity.createdAt,
    updatedAt: entity.updatedAt,
    hint: entity.hint,
    imageUrl: entity.imageUrl,
    audioUrl: entity.audioUrl,
    state: entity.state,
    repetitions: entity.repetitions,
    interval: entity.interval,
    easeFactor: entity.easeFactor,
    nextReviewAt: entity.nextReviewAt,
    lastReviewedAt: entity.lastReviewedAt,
    parentIds: entity.parentIds,
  );

  const CardModel._();

  /// Convert to [CardEntity].
  CardEntity toEntity() {
    return CardEntity(
      id: id,
      deckId: deckId,
      userId: userId,
      front: front,
      back: back,
      createdAt: createdAt,
      updatedAt: updatedAt,
      hint: hint,
      imageUrl: imageUrl,
      audioUrl: audioUrl,
      state: state,
      repetitions: repetitions,
      interval: interval,
      easeFactor: easeFactor,
      nextReviewAt: nextReviewAt,
      lastReviewedAt: lastReviewedAt,
      parentIds: parentIds,
    );
  }
}
