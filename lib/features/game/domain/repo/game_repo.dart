import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Game repository;
abstract interface class GameRepo {
  /// fetches flashcards.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcards(DeckEntity deck);

  /// Fetches flashcards for learning.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsLearn(
    DeckEntity deck,
  );

  /// Fetches flashcards for repeating.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsRepeat(
    DeckEntity deck,
  );

  /// Fetches flashcards for studied words.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsStudied(
    DeckEntity deck,
  );

  /// Fetches flashcards for problematic words.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsProblematic(
    DeckEntity deck,
  );

  /// Updates card.
  Future<Either<Failure, CardEntity>> updateCard(CardEntity newCard);

  /// Updates cards.
  Future<Either<Failure, List<CardEntity>>> updateCards(
    List<CardEntity> newCards,
  );
}
