import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deck_notifier.g.dart';

/// Notifier of deck.
@riverpod
class DeckNotifier extends _$DeckNotifier {
  @override
  Stream<List<DeckEntity>> build(String? parentId) async* {
    final user = await ref.watch(authNotifierProvider.future);

    if (user == null) {
      yield [];
      return;
    }

    final stream = ref.watch(fetchDecksByIdViaStreamUseCaseProvider)(
      parentId,
    );

    await for (final failureOrDecks in stream) {
      yield failureOrDecks.fold(
            (failure) {
          ref
              .read(talkerProvider)
              .error(failure.message, failure, StackTrace.current);
          throw Exception(failure.message);
        },
            (decks) => decks,
      );
    }
  }
}
