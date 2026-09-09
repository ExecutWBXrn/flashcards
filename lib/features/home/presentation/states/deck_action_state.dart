
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_action_state.freezed.dart';

/// Deck Action
@freezed
sealed class DeckAction with _$DeckAction {
  const factory DeckAction.delete() = Delete;
  const factory DeckAction.move() = Move;
}
