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

  /// Changing state from state -> success -> initial
  void _setSuccess() {
    state = const DeckSuccess();
    state = const DeckInitial();
  }

  /// Changing state from state -> error -> initial
  void _setError(Failure failure, StackTrace stackTrace) {
    state = DeckError(failure.message, StackTrace.current);
    state = const DeckInitial();
  }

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

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
        return null;
      },
      (entity) {
        _setSuccess();
        return entity;
      },
    );
  }

  /// Update deck method.
  Future<DeckEntity?> updateDeck(DeckEntity entity) async {
    state = const DeckLoading('Updating deck');

    final result = await ref.read(updateDeckUseCaseProvider)(entity);

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
        return null;
      },
      (entity) {
        _setSuccess();
        return entity;
      },
    );
  }

  /// Delete deck method.
  Future<void> deleteDeck(DeckEntity entity) async {
    state = const DeckLoading('Deleting deck');

    final result = await ref.read(deleteDeckUseCaseProvider)(entity);

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
        return null;
      },
      (_) {
        _setSuccess();
        return null;
      },
    );
  }

  /// Delete decks method.
  Future<void> deleteDecks(Set<DeckEntity> decks) async {
    state = const DeckLoading('Deleting decks');

    final ids = decks.map((deck) => deck.id).toSet();

    final result = await ref.read(deleteDecksUseCaseProvider)(ids);

    return await result.fold(
      (failure) {
        _setError(failure, StackTrace.current);
      },
      (_) {
        _setSuccess();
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
      _setError(const UpdateFailure('Fail to move deck'), StackTrace.current);
      return <Either<Failure, void>>[];
    });

    _setSuccess();
  }
}
