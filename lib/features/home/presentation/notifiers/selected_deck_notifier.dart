import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_deck_notifier.g.dart';

/// [SelectedDeckNotifier] provider.
@riverpod
class SelectedDeckNotifier extends _$SelectedDeckNotifier {
  @override
  Set<DeckEntity> build() => {};

  /// Select decks.
  void selectDeck(DeckEntity deck) {
    state = {...state, deck};
  }

  /// Unselect deck.
  void unselectDeck(DeckEntity deck) {
    state = state.where((i) => i.id != deck.id).toSet();
  }

  /// Unselect all decks.
  void clear() {
    state = {};
  }
}
