import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_flashcard_notifier.g.dart';

/// [SelectedFlashcardNotifier] provider.
@riverpod
class SelectedFlashcardNotifier extends _$SelectedFlashcardNotifier {
  @override
  Set<CardEntity> build() => {};

  /// Select decks.
  void selectCard(CardEntity card) {
    state = {...state, card};
  }

  /// Unselect deck.
  void unselectCard(CardEntity card) {
    state = state.where((i) => i.id != card.id).toSet();
  }

  /// Unselect all decks.
  void clear() {
    state = {};
  }
}
