import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';

/// Game data source.
abstract interface class GameDs {
  /// Fetches flashcards.
  Future<List<CardModel>> fetchFlashcards(DeckModel deck);

  /// Fetches flashcards for learning.
  Future<List<CardModel>> fetchFlashcardsLearn(DeckModel deck);

  /// Fetches flashcards for repeating.
  Future<List<CardModel>> fetchFlashcardsRepeat(DeckModel deck);

  /// Fetches flashcards for studied words.
  Future<List<CardModel>> fetchFlashcardsStudied(DeckModel deck);

  /// Fetches flashcards for problematic words.
  Future<List<CardModel>> fetchFlashcardsProblematic(DeckModel deck);

  /// Updates card.
  Future<CardModel> updateCard(CardModel newCard);

  /// Updates cards.
  Future<List<CardModel>> updateCards(List<CardModel> newCards);
}
