import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/presentation/controllers/states/flashcard_state.dart';
import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'flashcard_controller.g.dart';

/// Controller that defines states of CUD flashcard operations.
@riverpod
final class FlashcardControllerNotifier extends _$FlashcardControllerNotifier {
  @override
  FlashcardState build() => const FlashcardInitial();

  /// Changing state from state -> success -> initial
  void _setSuccess() {
    state = const FlashcardSuccess();
    state = const FlashcardInitial();
  }

  /// Changing state from state -> error -> initial
  void _setError(Failure failure, StackTrace stackTrace) {
    state = FlashcardError(failure.message, StackTrace.current);
    state = const FlashcardInitial();
  }

  /// Creates new flashcard.
  Future<void> createCard(String front, String back, DeckEntity deck) async {
    state = const FlashcardLoading('Creating card...');

    final result = await ref.read(createFlashcardUseCaseProvider)(
      front: front,
      back: back,
      deck: deck,
    );

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
      },
      (_) {
        _setSuccess();
      },
    );
  }

  /// Updates existing flashcard.
  Future<void> updateCard(String front, String back, CardEntity oldCard) async {
    if (front == oldCard.front && back == oldCard.back) return;
    state = const FlashcardLoading('Updating card...');

    final newCard = oldCard.copyWith(front: front, back: back);

    final result = await ref.read(updateFlashcardUseCaseProvider)(newCard);

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
      },
      (_) {
        _setSuccess();
      },
    );
  }

  /// Move flashcard to another deck.
  Future<void> moveCard(Set<CardEntity> entity, DeckEntity deck) async {
    state = const FlashcardLoading('Moving flashcard...');

    final result = await ref.read(moveFlashcardUseCaseProvider)(entity, deck);

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
      },
      (_) {
        _setSuccess();
      },
    );
  }

  /// Deletes flashcards.
  Future<void> deleteCards(Set<CardEntity> entities) async {
    state = const FlashcardLoading('Deleting flashcards');

    final result = await ref.read(deleteFlashcardsUseCaseProvider)(entities);

    return await result.fold((failure) {
      _setError(failure, StackTrace.current);
    }, (_) {
      _setSuccess();
    });
  }
}
