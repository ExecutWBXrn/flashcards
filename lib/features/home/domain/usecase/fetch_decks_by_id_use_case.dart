
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Fetch decks use case.
final class FetchDecksUseCase {

  /// Constructor of [FetchDecksUseCase].
  FetchDecksUseCase(this._repository);

  final DeckRepo _repository;

  /// Call method.
  Future<Either<Failure, List<DeckEntity>>> call(String? parentId) async {
    return await _repository.fetchDecksById(parentId);
  }

}
