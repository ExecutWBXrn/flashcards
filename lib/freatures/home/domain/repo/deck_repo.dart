
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Manipulating deck repository.
abstract interface class DeckRepo {
  /// Creates deck.
  Future<Either<Failure, void>> createDeck(DeckEntity entity);

  /// Update deck.
  Future<Either<Failure, DeckEntity>> updateDeck(DeckEntity entity);

  /// Delete deck.
  Future<Either<Failure, void>> deleteDeck(DeckEntity entity);

  /// Delete decks by ids.
  Future<Either<Failure, void>> deleteDecks(Set<String> ids);

  /// Fetch decks of user.
  Future<Either<Failure, List<DeckEntity>>> fetchDecksById(String? parentId);

  /// Fetch deck by id.
  Future<Either<Failure, DeckEntity>> fetchDeckById(String id);

  /// Generates deck id.
  String generateId();
}
