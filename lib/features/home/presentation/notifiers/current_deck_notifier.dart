

import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_deck_notifier.g.dart';

/// Current deck notifier.
@riverpod
class CurrentDeckNotifier extends _$CurrentDeckNotifier {
  @override
  DeckEntity? build() => null;

  /// Set new deck state.
  // ignore: use_setters_to_change_properties
  void changeDeck(DeckEntity deck) {
    state = deck;
  }

  /// Clear state.
  void clear() {
    state = null;
  }

}
