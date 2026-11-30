import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Move flashcard use case.
final class MoveFlashcardUseCase {
  /// Constructor of [MoveFlashcardUseCase].
  MoveFlashcardUseCase(this._repository);

  final FlashcardRepo _repository;

  /// Call method.
  Future<Either<Failure, void>> call(
    Set<CardEntity> entity,
    DeckEntity deck,
  ) async {
    return await _repository.moveFlashcard(entity.toList(), deck);
  }
}
