import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/data/datasource/remote/deck_ds.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [DeckRepo].
final class DeckRepoImpl implements DeckRepo {
  /// Constructor.
  DeckRepoImpl(this._deckDs, {required this._talker});

  final DeckDs _deckDs;
  final Talker _talker;

  @override
  Future<Either<Failure, void>> createDeck(DeckEntity entity) async {
    try {
      await _deckDs.createDeck(DeckModel.fromEntity(entity));
      _talker.log('successfully created deck');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / createDeck',
        e,
        st,
      );
      return const Left(CreateFailure('Fail to create deck'));
    }
  }

  @override
  String generateId() {
    return _deckDs.generateId();
  }

  @override
  Future<Either<Failure, List<DeckEntity>>> fetchDecksById(
    String? parentId,
  ) async {
    try {
      final deckModelsList = await _deckDs.fetchDeckModelsById(parentId);

      final deckEntitiesList = deckModelsList
          .map((deck) => deck.toEntity())
          .toList();

      return Right(deckEntitiesList);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / fetchDecksById',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch decks'));
    }
  }

  @override
  Stream<Either<Failure, List<DeckEntity>>> fetchDecksByIdStream(
    String? parentId,
  ) {
    return _deckDs
        .fetchDeckModelsByIdStream(parentId)
        .map<Either<Failure, List<DeckEntity>>>(
          (models) => Right(models.map((m) => m.toEntity()).toList()),
        )
        .handleError(
          (Object error, StackTrace stackTrace) =>
              Left<Failure, List<DeckEntity>>(FetchFailure(error.toString())),
        );
  }

  @override
  Future<Either<Failure, DeckEntity>> updateDeck(DeckEntity entity) async {
    try {
      final model = await _deckDs.updateDeck(DeckModel.fromEntity(entity));
      _talker.log('successfully updated deck');
      return Right(model.toEntity());
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / updateDeck',
        e,
        st,
      );
      return const Left(UpdateFailure('Fail to update deck'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDeck(DeckEntity entity) async {
    try {
      await _deckDs.deleteDeck(DeckModel.fromEntity(entity));
      _talker.log('successfully deleted deck');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / deleteDeck',
        e,
        st,
      );
      return const Left(DeleteFailure('Fail to delete deck'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDecks(Set<String> ids) async {
    try {
      await _deckDs.deleteDecks(ids.toList());
      _talker.log('successfully deleted decks');
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / deleteDecks',
        e,
        st,
      );
      return const Left(DeleteFailure('Fail to delete deck'));
    }
  }

  @override
  Future<Either<Failure, DeckEntity>> fetchDeckById(String id) async {
    try {
      final model = await _deckDs.fetchDeckModelById(id);
      _talker.log('successfully fetch deck');
      return Right(model.toEntity());
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / fetchDeckById',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch deck'));
    }
  }

  @override
  Future<Either<Failure, void>> moveDeck(
    DeckEntity mover,
    DeckEntity toMove,
  ) async {
    try {
      await _deckDs.moveDeck(
        DeckModel.fromEntity(mover),
        DeckModel.fromEntity(toMove),
      );
      return const Right(null);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in home repo impl / DeckRepoImpl / moveDecks',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to move deck'));
    }
  }
}
