import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/game/data/datasource/game_ds.dart';
import 'package:flashcards/features/game/domain/repo/game_repo.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
import 'package:flashcards/shared/data/models/flashcard_model.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [GameRepo].
class GameRepoImpl implements GameRepo {
  /// Constructor of [GameRepoImpl].
  GameRepoImpl({required this._gameDs, required this._talker});

  final GameDs _gameDs;
  final Talker _talker;

  @override
  Future<Either<Failure, List<CardEntity>>> fetchFlashcards(
    DeckEntity deck,
  ) async {
    try {
      final cardModels = await _gameDs.fetchFlashcards(
        DeckModel.fromEntity(deck),
      );
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcards',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsLearn(
    DeckEntity deck,
  ) async {
    try {
      final cardModels = await _gameDs.fetchFlashcardsLearn(
        DeckModel.fromEntity(deck),
      );
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsLearn',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsProblematic(
    DeckEntity deck,
  ) async {
    try {
      final cardModels = await _gameDs.fetchFlashcardsProblematic(
        DeckModel.fromEntity(deck),
      );
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsProblematic',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsRepeat(
    DeckEntity deck,
  ) async {
    try {
      final cardModels = await _gameDs.fetchFlashcardsRepeat(
        DeckModel.fromEntity(deck),
      );
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsRepeat',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> fetchFlashcardsStudied(
    DeckEntity deck,
  ) async {
    try {
      final cardModels = await _gameDs.fetchFlashcardsStudied(
        DeckModel.fromEntity(deck),
      );
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsStudied',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }

  @override
  Future<Either<Failure, CardEntity>> updateCard(CardEntity card) async {
    try {
      final updatedCard = await _gameDs.updateCard(CardModel.fromEntity(card));
      return Right(updatedCard.toEntity());
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsStudied',
        e,
        st,
      );
      return Left(FetchFailure('Fail to update ${card.back} / ${card.front}'));
    }
  }

  @override
  Future<Either<Failure, List<CardEntity>>> updateCards(
    List<CardEntity> newCards,
  ) async {
    try {
      final newCardsModels = newCards.map(CardModel.fromEntity).toList();

      final updatedCardsModels = await _gameDs.updateCards(newCardsModels);

      final updatedCards = updatedCardsModels
          .map((el) => el.toEntity())
          .toList();

      return Right(updatedCards);
    } on Exception catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcardsStudied',
        e,
        st,
      );
      return Left(FetchFailure('Fail to update ${newCards.length} cards'));
    }
  }
}
