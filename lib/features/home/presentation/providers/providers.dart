import 'package:flashcards/features/home/data/datasource/remote/deck_ds.dart';
import 'package:flashcards/features/home/data/datasource/remote/deck_ds_impl.dart';
import 'package:flashcards/features/home/data/repo_impl/deck_repo_impl.dart';
import 'package:flashcards/features/home/domain/repo/deck_repo.dart';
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
@riverpod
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
