
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';

/// Flashcard datasource.
abstract interface class FlashcardDs {
  /// Creates flashcard.
  Future<void> createFlashcard(CardModel model);

  /// Generates doc id.
  String generateId();

  /// Updates flashcard.
  Future<void> updateFlashcard(CardModel model);

  /// Fetches flashcards by parentDeck.
  Stream<List<CardModel>> fetchFlashcardsByParentId(String id);

  /// Moves flashcard to another deck.
  Future<void> moveFlashcard(List<CardModel> model, DeckModel deck);

  /// Deletes flashcards.
  Future<void> deleteFlashcards(List<CardModel> models);
}
