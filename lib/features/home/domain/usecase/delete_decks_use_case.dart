import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:fpdart/fpdart.dart';

/// Delete deck use case.
final class DeleteDecksUseCase {
  /// Constructor of [DeleteDecksUseCase].
  DeleteDecksUseCase(this._repository, this._user);

  final DeckRepo _repository;
  final User? _user;

  /// Call method.
  Future<Either<Failure, void>> call(Set<String> ids) async {
    final userId = _user?.uid;

    if (userId == null) return const Left(AuthNotSignedInFailure());

    return await _repository.deleteDecks(ids);
  }

}
