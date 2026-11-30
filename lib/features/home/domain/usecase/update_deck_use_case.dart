

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Updated deck use case.
final class UpdateDeckUseCase {
  /// Constructor of UpdateDeckUseCase.
  UpdateDeckUseCase(this._repository, this._user);

  final DeckRepo _repository;
  final User? _user;

  /// Call method.
  Future<Either<Failure, DeckEntity>> call(DeckEntity entity) async {
    final userId = _user?.uid;

    if (userId == null) return const Left(AuthNotSignedInFailure());

    return await _repository.updateDeck(entity);
  }
}
