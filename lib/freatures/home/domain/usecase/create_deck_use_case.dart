import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/freatures/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Create deck use case.
final class CreateDeckUseCase {
  /// Constructor of [CreateDeckUseCase].
  CreateDeckUseCase(this._repository, this._user);

  final DeckRepo _repository;
  final User? _user;

  /// Call method.
  Future<Either<Failure, DeckEntity>> call(
    String name,
    String description,
    String? parentId,
    Set<String> parentIds,
  ) async {
    final userId = _user?.uid;

    if (userId == null) return const Left(AuthNotSignedInFailure());

    final now = DateTime.now();

    final id = _repository.generateId();

    final entity = DeckEntity(
      id: id,
      title: name,
      description: description,
      userId: userId,
      updatedAt: now,
      createdAt: now,
      parentId: parentId,
      parentIds: parentIds,
    );

    final result = await _repository.createDeck(entity);

    return result.map((_) => entity);
  }
}
