import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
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
  Future<Either<Failure, List<CardEntity>>> call(DeckEntity deck) async {
    final result = await _repository.fetchFlashcards(deck);

    return result.fold(
      (error) {
        return Left<Failure, List<CardEntity>>(error);
      },
      (data) {
        return Right(data);
      },
    );
  }
}
