import 'package:flashcards/features/home/data/datasource/remote/deck_ds.dart';
import 'package:flashcards/features/home/data/datasource/remote/deck_ds_impl.dart';
import 'package:flashcards/features/home/data/datasource/remote/flashcard_ds.dart';
import 'package:flashcards/features/home/data/datasource/remote/flashcard_ds_impl.dart';
import 'package:flashcards/features/home/data/repo_impl/deck_repo_impl.dart';
import 'package:flashcards/features/home/data/repo_impl/flashcard_repo_impl.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
import 'package:flashcards/features/home/domain/repo/flashcard_repo.dart';
import 'package:flashcards/features/home/domain/usecase/delete_flashcards_use_case.dart';
import 'package:flashcards/features/home/domain/usecase/move_flashcard_use_case.dart';
import 'package:flashcards/features/home/domain/usecase/usecase.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'providers.g.dart';

/// [DeckDs] provider.
@Riverpod(keepAlive: true)
DeckDs deckDs(Ref ref) => DeckDsImpl(
  ref.read(firestoreProvider),
  ref.read(authNotifierProvider).valueOrNull,
  talker: ref.read(talkerProvider),
);

/// [DeckRepo] provider.
@Riverpod(keepAlive: true)
DeckRepo deckRepo(Ref ref) =>
    DeckRepoImpl(ref.read(deckDsProvider), talker: ref.read(talkerProvider));

/// [FlashcardDs] provider.
@Riverpod(keepAlive: true)
FlashcardDs flashcardDs(Ref ref) => FlashcardDsImpl(
  ref.read(firestoreProvider),
  ref.read(authNotifierProvider).valueOrNull,
  talker: ref.read(talkerProvider),
);

/// [FlashcardRepo] provider.
@Riverpod(keepAlive: true)
FlashcardRepo flashcardRepo(Ref ref) => FlashcardRepoImpl(
  ref.read(flashcardDsProvider),
  talker: ref.read(talkerProvider),
);

/// [CreateDeckUseCase] provider.
@riverpod
CreateDeckUseCase createDeckUseCase(Ref ref) => CreateDeckUseCase(
  ref.read(deckRepoProvider),
  ref.read(authNotifierProvider).valueOrNull,
);

/// [FetchDecksUseCase] provider.
@riverpod
FetchDecksUseCase fetchDecksUseCase(Ref ref) =>
    FetchDecksUseCase(ref.read(deckRepoProvider));

/// [FetchDecksByIdViaStreamUseCase] provider.
@Riverpod(keepAlive: true)
FetchDecksByIdViaStreamUseCase fetchDecksByIdViaStreamUseCase(Ref ref) =>
    FetchDecksByIdViaStreamUseCase(ref.read(deckRepoProvider));

/// [UpdateDeckUseCase] provider.
@riverpod
UpdateDeckUseCase updateDeckUseCase(Ref ref) => UpdateDeckUseCase(
  ref.read(deckRepoProvider),
  ref.read(authNotifierProvider).valueOrNull,
);

/// [DeleteDeckUseCase] provider.
@riverpod
DeleteDeckUseCase deleteDeckUseCase(Ref ref) => DeleteDeckUseCase(
  ref.read(deckRepoProvider),
  ref.read(authNotifierProvider).valueOrNull,
);

/// [DeleteDecksUseCase] provider.
@riverpod
DeleteDecksUseCase deleteDecksUseCase(Ref ref) => DeleteDecksUseCase(
  ref.read(deckRepoProvider),
  ref.read(authNotifierProvider).valueOrNull,
);

/// [MoveDeckUseCase] provider.
@riverpod
MoveDeckUseCase moveDeckUseCase(Ref ref) => MoveDeckUseCase(
  ref.read(deckRepoProvider),
  ref.read(authNotifierProvider).valueOrNull,
);

/// [FetchDeckByIdUseCase] provider.
@riverpod
FetchDeckByIdUseCase fetchDeckByIdUseCase(Ref ref) =>
    FetchDeckByIdUseCase(ref.read(deckRepoProvider));

/// [CreateFlashcardUseCase] provider.
@riverpod
CreateFlashcardUseCase createFlashcardUseCase(Ref ref) =>
    CreateFlashcardUseCase(
      ref.read(flashcardRepoProvider),
      ref.read(authNotifierProvider).valueOrNull,
    );

/// [FetchFlashcardsByIdViaStream] provider.
@Riverpod(keepAlive: true)
FetchFlashcardsByIdViaStream fetchFlashcardsByIdViaStream(Ref ref) =>
    FetchFlashcardsByIdViaStream(ref.read(flashcardRepoProvider));

/// [UpdateFlashcardUseCase] provider.
@riverpod
UpdateFlashcardUseCase updateFlashcardUseCase(Ref ref) =>
    UpdateFlashcardUseCase(ref.read(flashcardRepoProvider));

/// [MoveFlashcardUseCase] provider.
@riverpod
MoveFlashcardUseCase moveFlashcardUseCase(Ref ref) =>
    MoveFlashcardUseCase(ref.read(flashcardRepoProvider));

/// [DeleteFlashcardsUseCase] provider.
@riverpod
DeleteFlashcardsUseCase deleteFlashcardsUseCase(Ref ref) =>
    DeleteFlashcardsUseCase(ref.read(flashcardRepoProvider));
