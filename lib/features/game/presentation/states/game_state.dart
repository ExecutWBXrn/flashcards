import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_state.freezed.dart';

/// States of game
@freezed
sealed class GameState with _$GameState {
  const factory GameState.initial() = GameInitial;
  const factory GameState.loading(String message) = GameLoading;
  const factory GameState.success() = GameSuccess;
  const factory GameState.error(Object error, StackTrace stackTrace) =
      GameError;
}
