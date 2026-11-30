
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Update flashcard use case
final class UpdateFlashcardUseCase {
  /// Constructor of [UpdateFlashcardUseCase].
  UpdateFlashcardUseCase(this._repository);

  final FlashcardRepo _repository;

  /// Call method.
  Future<Either<Failure, void>> call(CardEntity entity) async {
    return await _repository.updateFlashcard(entity);
  }

}
