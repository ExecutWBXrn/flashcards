import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Fetch flashcards by id via stream.
final class FetchFlashcardsByIdViaStream {
  /// Constructor of [FetchFlashcardsByIdViaStream].
  FetchFlashcardsByIdViaStream(this._repository);

  final FlashcardRepo _repository;

  /// Call method.
  Stream<Either<Failure, List<CardEntity>>> call(String id) {
    return _repository.fetchFlashcardsByParentId(id);
  }
}
