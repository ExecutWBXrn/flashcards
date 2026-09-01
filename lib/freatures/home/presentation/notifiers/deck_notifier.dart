import 'package:flashcards/freatures/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deck_notifier.g.dart';

/// Notifier of deck.
@riverpod
class DeckNotifier extends _$DeckNotifier {
  @override
  Future<List<DeckEntity>> build(String? parentId) async {
    final user = await ref.watch(authNotifierProvider.future);

    if (user == null) {
      return [];
    }

    final deckEntityList = await ref.read(fetchDecksUseCaseProvider)(parentId);

    return deckEntityList.fold(
      (failure) {
        throw failure;
      },
      (data) {
        return data;
      },
    );
  }

  /// Adds deck to current state.
  void addDeck(DeckEntity entity) {
    state.mapOrNull(
      data: (data) {
        state = AsyncData(data.value..add(entity));
      },
    );
  }

  /// Update deck of current state.
  void updateDeck(DeckEntity entity) {
    state.mapOrNull(
      data: (data) {
        final newEntity = data.value
          ..removeWhere((item) => item.id == entity.id)
          ..add(entity);

        state = AsyncData(newEntity);
      },
    );
  }

  /// Delete deck of current state.
  void deleteDeck(DeckEntity entity) {
    state.mapOrNull(
      data: (data) {
        state = AsyncData(data.value..remove(entity));
      },
    );
  }

  /// Delete decks of current state.
  void deleteDecks(Set<String> ids) {
    state.mapOrNull(
      data: (data) {
        state = AsyncData(
          data.value..removeWhere((deck) => ids.contains(deck.id)),
        );
      },
    );
  }
}
