import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/domain/repo/game_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Fetch flashcards for game use case.
final class FetchFlashcardsUseCase {
  /// Constructor of [FetchFlashcardsUseCase].
  FetchFlashcardsUseCase({required this._repository});

  final GameRepo _repository;

  /// Call method.
  Future<Either<Failure, List<CardEntity>>> call(
    DeckEntity deck,
    GameModeEnum gameMode,
  ) async {
    final result = await switch (gameMode) {
      GameModeEnum.learning => _repository.fetchFlashcardsLearn(deck),
      GameModeEnum.repeating => _repository.fetchFlashcardsRepeat(deck),
      GameModeEnum.studied => _repository.fetchFlashcardsStudied(deck),
      GameModeEnum.problematic => _repository.fetchFlashcardsProblematic(deck),
    };

    return await result.fold(
      (error) {
        return Left<Failure, List<CardEntity>>(error);
      },
      (data) {
        return Right(data);
      },
    );
  }
}
