

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_deck_notifier.g.dart';

/// [SelectedDeckNotifier] provider.
@riverpod
class SelectedDeckNotifier extends _$SelectedDeckNotifier {

  @override
  Set<String> build() => {};

  /// Select decks.
  void selectDeck(String id) {
    state = {...state, id};
  }

  /// Unselect deck.
  void unselectDeck(String id) {
    state = state.where((i) => i != id).toSet();
  }

  /// Unselect all decks.
  void clear() {
    state = {};
  }

}
