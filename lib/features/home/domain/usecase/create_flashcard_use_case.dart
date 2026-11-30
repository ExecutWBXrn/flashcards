import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';

/// Create flashcard use case.
final class CreateFlashcardUseCase {
  /// Constructor of [CreateFlashcardUseCase].
  CreateFlashcardUseCase(this._repository, this._user);

  final FlashcardRepo _repository;
  final User? _user;

  /// Call method.
  Future<Either<Failure, void>> call({
    required String front,
    required String back,
    required DeckEntity deck,
  }) async {
    final userId = _user?.uid;

    if (userId == null) return const Left(AuthNotSignedInFailure());

    final id = _repository.generateId();

    final now = DateTime.now();

    final entity = CardEntity(
      id: id,
      deckId: deck.id,
      userId: userId,
      front: front,
      back: back,
      createdAt: now,
      updatedAt: now,
      parentIds: [...deck.parentIds, deck.id],
    );

    return await _repository.createFlashcard(entity);
  }
}
