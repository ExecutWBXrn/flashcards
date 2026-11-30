

import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Fetch deck by id use case.
final class FetchDeckByIdUseCase {
  /// Constructor of [FetchDeckByIdUseCase].
  FetchDeckByIdUseCase(this._repository);

  final DeckRepo _repository;

  /// Call method.
  Future<Either<Failure, DeckEntity>> call(String id) async {
    return await _repository.fetchDeckById(id);
  }
}
