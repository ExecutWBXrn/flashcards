import 'package:flashcards/core/constants/game_constants.dart';
import 'package:flashcards/core/router/router.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/entities/guess_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/features/game/presentation/notifiers/game_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guess_game_notifier.g.dart';

/// Guess game notifier.
@riverpod
final class GuessGameNotifier extends _$GuessGameNotifier {
  @override
  GuessEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) {
    final flashcardsList = game.flashcards.isNotEmpty
        ? (game.flashcards.toList()
            ..sort((a, b) => a.repetitions.compareTo(b.repetitions)))
        : <CardEntity>[];

    final chunk = flashcardsList.sublist(
      game.currentCycle * GameConstants.gameMaxChunk,
      flashcardsList.length >
              (game.currentCycle + 1) * GameConstants.gameMaxChunk
          ? (game.currentCycle + 1) * GameConstants.gameMaxChunk
          : flashcardsList.length,
    )..shuffle();

    return GuessEntity(
      flashcards: flashcardsList,
      chunk: chunk.toSet(),
      card:
          chunk.firstOrNull ??
          CardEntity(
            id: '',
            deckId: '',
            userId: '',
            front: '',
            back: '',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
      shuffledChunk: List.of(chunk)..shuffle(),
    );
  }

  /// Checks chosen card with chunk.
  Future<void> check(CardEntity card, {int milliseconds = 400}) async {
    if (state.isCorrect != null) return;

    if (state.card == card && state.incorrectCard == null) {
      state = state.copyWith(
        isCorrect: true,
        checkedCard: card,
        cardNumber: state.cardNumber + 1,
        checkedChunkCards: {...state.checkedChunkCards, card},
      );
    } else if (state.card == card) {
      final targetCard = state.card;
      state = state.copyWith(
        isCorrect: true,
        checkedCard: card,
        incorrectCard: null,
        chunk: Set.of(state.chunk)
          ..remove(targetCard)
          ..add(targetCard),
      );
    } else {
      state = state.copyWith(
        isCorrect: false,
        checkedCard: card,
        incorrectCard: card,
      );
    }

    await Future<void>.delayed(Duration(milliseconds: milliseconds));

    var newState = state.copyWith(isCorrect: null, checkedCard: null);

    if (newState.cardNumber < newState.chunk.length) {
      if (newState.incorrectCard == null) {
        newState = newState.copyWith(
          card: newState.chunk.elementAt(newState.cardNumber),
          shuffledChunk: List.of(newState.shuffledChunk)..shuffle(),
        );
      } else {
        newState = newState.copyWith(
          card: newState.chunk.elementAt(newState.cardNumber),
        );
      }

      state = newState;
    } else {
      state = newState;
      await _handleChunkCompletion();
    }
  }

  Future<void> _handleChunkCompletion() async {
    final router = ref.read(routerProvider);

    if (state.checkedChunkCards.length >= state.chunk.length) {
      if (game.gameMode == GameModeEnum.learning) {
        await router.pushReplacement('/game/recall', extra: [game.deck, game]);
      } else {
        if (game.cycles <= game.currentCycle) {
          if (router.canPop()) {
            router.pop();
          }
        } else {
          ref
              .read(
            gameProvider(
                  deck,
                  gameEntity: gameDummy,
                  gameMode: gameMode,
                ).notifier,
              )
              .cycleUp(List.of(state.chunk));
        }
      }
    }
  }
}
