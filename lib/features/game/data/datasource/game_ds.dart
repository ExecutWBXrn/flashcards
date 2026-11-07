import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';

/// Game data source.
abstract interface class GameDs {
  /// Fetches flashcards.
  Future<List<CardModel>> fetchFlashcards(DeckModel deck);
}
