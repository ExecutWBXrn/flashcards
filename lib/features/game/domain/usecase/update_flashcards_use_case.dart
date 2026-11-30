import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/game/domain/repo/game_repo.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Update flashcards for game use case.
final class UpdateFlashcardsUseCase {
  /// Constructor of [UpdateFlashcardsUseCase].
  UpdateFlashcardsUseCase({required this._repository});

  final GameRepo _repository;

  /// Call method.
  Future<Either<Failure, List<CardEntity>>> call(Set<CardEntity> cards) async {
    final result = await _repository.updateCards(cards.toList());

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
