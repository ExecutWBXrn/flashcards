import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Flashcard repository.
abstract interface class FlashcardRepo {
  /// Creates flashcard.
  Future<Either<Failure, void>> createFlashcard(CardEntity entity);

  /// Generates doc id.
  String generateId();

  /// Updates flashcard.
  Future<Either<Failure, void>> updateFlashcard(CardEntity entity);

  /// Fetches flashcards by parentDeck.
  Stream<Either<Failure, List<CardEntity>>> fetchFlashcardsByParentId(
    String id,
  );

  /// Moves flashcard to deck.
  Future<Either<Failure, void>> moveFlashcard(
    List<CardEntity> entity,
    DeckEntity deck,
  );

  /// Deletes flashcard.
  Future<Either<Failure, void>> deleteFlashcard(List<CardEntity> entities);
}
