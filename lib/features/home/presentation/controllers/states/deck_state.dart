
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_state.freezed.dart';

/// State of deck.
@freezed
sealed class DeckState with _$DeckState {
  const factory DeckState.initial() = DeckInitial;

  const factory DeckState.loading(String message) = DeckLoading;

  const factory DeckState.success() = DeckSuccess;

  const factory DeckState.error(Object error, StackTrace stackTrace) =
  DeckError;
}

