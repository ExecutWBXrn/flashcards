import 'package:flashcards/features/home/presentation/controllers/states/flashcard_state.dart';
import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'flashcard_controller.g.dart';

/// Controller that defines states of CUD flashcard operations.
@riverpod
final class FlashcardControllerNotifier extends _$FlashcardControllerNotifier {
  @override
  FlashcardState build() => const FlashcardInitial();

  /// Creates new flashcard.
  Future<void> createCard(String front, String back, String deckId) async {
    state = const FlashcardLoading('Creating card...');

    final result = await ref.read(createFlashcardUseCaseProvider)(
      front: front,
      back: back,
      deckId: deckId,
    );

    return result.fold(
      (failure) {
        state = FlashcardError(failure.message, StackTrace.current);
        state = const FlashcardInitial();
      },
      (_) {
        state = const FlashcardSuccess();
        state = const FlashcardInitial();
      },
    );
  }

  /// Updates existing flashcard.
  Future<void> updateCard(String front, String back, CardEntity oldCard) async {
    if (front == oldCard.front && back == oldCard.back) return;
    state = const FlashcardLoading('Updating card...');

    final newCard = oldCard.copyWith(front: front, back: back);

    final result = await ref.read(updateFlashcardUseCaseProvider)(newCard);

    return result.fold(
      (failure) {
        state = FlashcardError(failure.message, StackTrace.current);
        state = const FlashcardInitial();
      },
      (_) {
        state = const FlashcardSuccess();
        state = const FlashcardInitial();
      },
    );
  }

  /// Move flashcard to another deck.
  Future<void> moveCard(Set<CardEntity> entity, String deckId) async {
    state = const FlashcardLoading('Moving flashcard...');

    final result = await ref.read(moveFlashcardUseCaseProvider)(entity, deckId);

    return result.fold(
      (failure) {
        state = FlashcardError(failure.message, StackTrace.current);
        state = const FlashcardInitial();
      },
      (_) {
        state = const FlashcardSuccess();
        state = const FlashcardInitial();
      },
    );
  }
}
