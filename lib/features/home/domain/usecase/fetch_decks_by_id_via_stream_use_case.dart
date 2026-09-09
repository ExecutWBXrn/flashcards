

import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Fetch decks use case by stream.
final class FetchDecksByIdViaStreamUseCase {

  /// Constructor of [FetchDecksByIdViaStreamUseCase].
  FetchDecksByIdViaStreamUseCase(this._repository);

  final DeckRepo _repository;

  /// Call method.
  Stream<Either<Failure, List<DeckEntity>>> call(String? parentId) {
    return _repository.fetchDecksByIdStream(parentId);
  }

}
