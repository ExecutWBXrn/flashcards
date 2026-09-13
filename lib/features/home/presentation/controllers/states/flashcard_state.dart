import 'package:freezed_annotation/freezed_annotation.dart';

part 'flashcard_state.freezed.dart';

/// Flashcard states.
@freezed
sealed class FlashcardState with _$FlashcardState {
  const factory FlashcardState.initial() = FlashcardInitial;

  const factory FlashcardState.loading(String message) = FlashcardLoading;

  const factory FlashcardState.success() = FlashcardSuccess;

  const factory FlashcardState.error(Object error, StackTrace stackTrace) =
  FlashcardError;
}
