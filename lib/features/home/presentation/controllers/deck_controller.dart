import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/presentation/controllers/states/deck_state.dart';
import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deck_controller.g.dart';

/// Controller that defines states of CUD deck operations.
@riverpod
final class DeckControllerNotifier extends _$DeckControllerNotifier {
  @override
  DeckState build() => const DeckInitial();

  /// Create deck method.
  Future<DeckEntity?> createDeck(
    String name,
    String description,
    String? parentId,
    Set<String>? parentIds,
  ) async {
    state = const DeckLoading('Creating deck');

    final newParentIds = parentId == null
        ? <String>{}
        : {...?parentIds, parentId};

    final result = await ref.read(createDeckUseCaseProvider)(
      name,
      description,
      parentId,
      newParentIds,
    );

    return result.fold(
      (failure) {
        state = DeckError(failure.message, StackTrace.current);
        state = const DeckInitial();
        return null;
      },
      (entity) {
        state = const DeckSuccess();
        state = const DeckInitial();
        return entity;
      },
    );
  }

  /// Update deck method.
  Future<DeckEntity?> updateDeck(DeckEntity entity) async {
    state = const DeckLoading('Updating deck');

    final result = await ref.read(updateDeckUseCaseProvider)(entity);

    return result.fold(
      (failure) {
        state = DeckError(failure.message, StackTrace.current);
        state = const DeckInitial();
        return null;
      },
      (entity) {
        state = const DeckSuccess();
        state = const DeckInitial();
        return entity;
      },
    );
  }

  /// Delete deck method.
  Future<void> deleteDeck(DeckEntity entity) async {
    state = const DeckLoading('Deleting deck');

    final result = await ref.read(deleteDeckUseCaseProvider)(entity);

    return result.fold(
      (failure) {
        state = DeckError(failure.message, StackTrace.current);
        state = const DeckInitial();
        return null;
      },
      (_) {
        state = const DeckSuccess();
        state = const DeckInitial();
        return null;
      },
    );
  }

  /// Delete decks method.
  Future<void> deleteDecks(Set<DeckEntity> decks) async {
    state = const DeckLoading('Deleting decks');

    final ids = decks.map((deck) => deck.id).toSet();

    final result = await ref.read(deleteDecksUseCaseProvider)(ids);

    return result.fold(
          (failure) {
        state = DeckError(failure.message, StackTrace.current);
        state = const DeckInitial();
        return null;
      },
          (_) {
        state = const DeckSuccess();
        state = const DeckInitial();
        return null;
      },
    );
  }

  /// Moving deck through application.
  Future<void> moveDecks(DeckEntity toMove, Set<DeckEntity> movers) async {
    state = const DeckLoading('Moving decks');

    final futures = movers.map(
          (deck) => ref.read(moveDeckUseCaseProvider).call(deck, toMove),
    );

    await Future.wait(futures).catchError((e) {
      state = DeckError('Fail to move deck', StackTrace.current);
      return <Either<Failure, void>>[];
    });

    state = const DeckSuccess();
    state = const DeckInitial();
  }
}
