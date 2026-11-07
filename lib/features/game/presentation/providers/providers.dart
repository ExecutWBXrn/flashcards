import 'package:flashcards/features/game/data/datasource/game_ds.dart';
import 'package:flashcards/features/game/data/datasource/game_ds_impl.dart';
import 'package:flashcards/features/game/data/repo_impl/game_repo_impl.dart';
import 'package:flashcards/features/game/domain/repo/game_repo.dart';
import 'package:flashcards/features/game/domain/usecase/fetch_flashcards_use_case.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'providers.g.dart';

/// [GameDs] provider.
@riverpod
GameDs gameDs(Ref ref) => GameDsImpl(
  firestore: ref.read(firestoreProvider),
  talker: ref.read(talkerProvider),
  user: ref.read(authNotifierProvider).valueOrNull,
);

/// [GameRepo] provider.
@riverpod
GameRepo gameRepo(Ref ref) => GameRepoImpl(
  gameDs: ref.read(gameDsProvider),
  talker: ref.read(talkerProvider),
);

/// [FetchFlashcardsUseCase] provider.
@riverpod
FetchFlashcardsUseCase fetchFlashcardsUseCase(Ref ref) =>
    FetchFlashcardsUseCase(repository: ref.read(gameRepoProvider));
