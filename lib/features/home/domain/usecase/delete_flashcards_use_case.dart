import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Delete flashcards use case.
final class DeleteFlashcardsUseCase {

  /// Constructor of [DeleteFlashcardsUseCase].
  DeleteFlashcardsUseCase(this._repository);

  final FlashcardRepo _repository;

  /// Call method.
  Future<Either<Failure, void>> call(Set<CardEntity> entities) async {
    return await _repository.deleteFlashcard(entities.toList());
  }

}
