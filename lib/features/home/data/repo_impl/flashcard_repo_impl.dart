import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/data/datasource/remote/flashcard_ds.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [FlashcardRepo].
final class FlashcardRepoImpl implements FlashcardRepo {
  /// Constructor of [FlashcardRepoImpl].
  FlashcardRepoImpl(this._flashcardDs, {required this._talker});

  final FlashcardDs _flashcardDs;
  final Talker _talker;

  @override
  Future<Either<Failure, void>> createFlashcard(CardEntity entity) async {
    try {
      await _flashcardDs.createFlashcard(CardModel.fromEntity(entity));
      _talker.log('successfully created flashcard $entity');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home / FlashcardRepoImpl / createFlashcard',
        e,
        st,
      );
      return Left(CreateFailure('Fail to create flashcard $entity'));
    }
  }

  @override
  Stream<Either<Failure, List<CardEntity>>> fetchFlashcardsByParentId(
    String id,
  ) {
    return _flashcardDs
        .fetchFlashcardsByParentId(id)
        .map<Either<Failure, List<CardEntity>>>(
          (models) => Right(models.map((model) => model.toEntity()).toList()),
        )
        .handleError(
          (e) => const Left<Failure, List<CardEntity>>(
            FetchFailure('Fail to fetch flashcard'),
          ),
        );
  }

  @override
  String generateId() {
    return _flashcardDs.generateId();
  }

  @override
  Future<Either<Failure, void>> updateFlashcard(CardEntity entity) async {
    try {
      await _flashcardDs.updateFlashcard(CardModel.fromEntity(entity));
      _talker.log('successfully updated flashcard: $entity');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home / FlashcardRepoImpl / updateFlashcard',
        e,
        st,
      );
      return Left(UpdateFailure('Fail to update flashcard: $entity'));
    }
  }

  @override
  Future<Either<Failure, void>> moveFlashcard(
    List<CardEntity> entity,
    DeckEntity deck,
  ) async {
    try {
      final models = entity.map(CardModel.fromEntity).toList();

      await _flashcardDs.moveFlashcard(models, DeckModel.fromEntity(deck));
      _talker.log('successfully moved flashcard: $entity');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error('Error in home / FlashcardRepoImpl / moveFlashcard', e, st);
      return Left(UpdateFailure('Fail to move flashcard: $entity'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFlashcard(
    List<CardEntity> entities,
  ) async {
    try {
      final models = entities.map(CardModel.fromEntity).toList();
      await _flashcardDs.deleteFlashcards(models);
      _talker.log('successfully deleted flashcards: $entities');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home / FlashcarsRepoImpl / delete flashcard',
        e,
        st,
      );
      return const Left(DeleteFailure('Fail to delete flashcards'));
    }
  }
}
