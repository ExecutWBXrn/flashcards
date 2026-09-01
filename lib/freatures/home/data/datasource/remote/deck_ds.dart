
import 'package:flashcards/shared/data/models/deck_model.dart';

/// Deck data source.
abstract interface class DeckDs {
  /// Create deck method.
  Future<void> createDeck(DeckModel model);

  /// Fetch deck models.
  Future<List<DeckModel>> fetchDeckModelsById(String? parentId);

  /// Fetch deck model.
  Future<DeckModel> fetchDeckModelById(String id);

  /// Update deck method.
  Future<DeckModel> updateDeck(DeckModel model);

  /// Delete deck method.
  Future<void> deleteDeck(DeckModel model);

  /// Delete decks method.
  Future<void> deleteDecks(List<String> ids);

  /// Generates deck id.
  String generateId();
}
