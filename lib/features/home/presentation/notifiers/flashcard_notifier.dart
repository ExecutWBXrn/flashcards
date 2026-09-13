import 'package:flashcards/features/home/presentation/providers/providers.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'flashcard_notifier.g.dart';

/// Flash card notifier.
@riverpod
class FlashcardNotifier extends _$FlashcardNotifier {
  @override
  Stream<List<CardEntity>> build(String deckId) async* {
    final user = await ref.watch(authNotifierProvider.future);

    if (user == null) {
      yield [];
    }

    final stream = ref.watch(fetchFlashcardsByIdViaStreamProvider)(deckId);

    await for (final failureOfFlashcards in stream) {
      yield failureOfFlashcards.fold((failure) {
        ref
            .read(talkerProvider)
            .error(failure, failure.message, StackTrace.current);
        throw Exception('Fail to fetch flashcards');
      }, (cards) => cards);
    }
  }
}
