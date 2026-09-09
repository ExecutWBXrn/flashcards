import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/features/home/domain/entities/deck_move_entity.dart';
import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deck_move_notifier.g.dart';

/// [DeckMoveNotifier] notifies fetched decks.
@riverpod
class DeckMoveNotifier extends _$DeckMoveNotifier {
  @override
  Future<DeckMoveEntity> build() async {
    final user = await ref.watch(authNotifierProvider.future);

    if (user == null) throw const AuthNotSignedInFailure();

    final deckEntityList = await ref.read(fetchDecksUseCaseProvider)(null);

    return deckEntityList.fold(
      (failure) {
        throw failure;
      },
      (data) {
        return DeckMoveEntity(currentDecks: data);
      },
    );
  }

  /// Fetches decks by parent id.
  Future<void> fetchDeckByParentId(DeckEntity chosenDeck) async {
    final result = await ref.read(fetchDecksUseCaseProvider)(chosenDeck.id);

    result.fold(
      (failure) {
        state = AsyncError(failure.message, StackTrace.current);
      },
      (data) {
        if (data.isNotEmpty) {
          state = AsyncData(
            DeckMoveEntity(currentDecks: data, previousDecks: state.value),
          );
        }
      },
    );
  }

  /// Moves up in tree.
  void moveBack() {
    state.mapOrNull(
      data: (data) {
        if (data.value.previousDecks == null) return;
        state = AsyncData(
          DeckMoveEntity(
            currentDecks: state.value!.previousDecks!.currentDecks,
            previousDecks: state.value?.previousDecks?.previousDecks,
          ),
        );
      },
    );
  }
}
