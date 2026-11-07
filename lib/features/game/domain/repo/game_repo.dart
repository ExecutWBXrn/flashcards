import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Game repository;
abstract interface class GameRepo {
  /// fetches flashcards.
  Future<Either<Failure, List<CardEntity>>> fetchFlashcards(DeckEntity deck);
}
