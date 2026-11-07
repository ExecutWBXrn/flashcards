import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/game/data/datasource/game_ds.dart';
import 'package:flashcards/features/game/domain/repo/game_repo.dart';
import 'package:flashcards/shared/data/models/deck_model.dart';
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
    } catch (e, st) {
      _talker.error(
        'Error in game repo impl / GameRepoImpl / fetchFlashcards',
        e,
        st,
      );
      return const Left(FetchFailure('Fail to fetch flashcards for game'));
    }
  }
}
