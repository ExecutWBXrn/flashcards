// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [GameDs] provider.

@ProviderFor(gameDs)
final gameDsProvider = GameDsProvider._();

/// [GameDs] provider.

final class GameDsProvider extends $FunctionalProvider<GameDs, GameDs, GameDs>
    with $Provider<GameDs> {
  /// [GameDs] provider.
  GameDsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameDsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameDsHash();

  @$internal
  @override
  $ProviderElement<GameDs> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameDs create(Ref ref) {
    return gameDs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameDs value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameDs>(value),
    );
  }
}

String _$gameDsHash() => r'58ef62d14201e0773ad374981fbce62081d91db2';

/// [GameRepo] provider.

@ProviderFor(gameRepo)
final gameRepoProvider = GameRepoProvider._();

/// [GameRepo] provider.

final class GameRepoProvider
    extends $FunctionalProvider<GameRepo, GameRepo, GameRepo>
    with $Provider<GameRepo> {
  /// [GameRepo] provider.
  GameRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gameRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gameRepoHash();

  @$internal
  @override
  $ProviderElement<GameRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GameRepo create(Ref ref) {
    return gameRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GameRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GameRepo>(value),
    );
  }
}

String _$gameRepoHash() => r'726234f5cfa40c2210cd8ee55685bceab5b7bf6a';

/// [FetchFlashcardsUseCase] provider.

@ProviderFor(fetchFlashcardsUseCase)
final fetchFlashcardsUseCaseProvider = FetchFlashcardsUseCaseProvider._();

/// [FetchFlashcardsUseCase] provider.

final class FetchFlashcardsUseCaseProvider
    extends
        $FunctionalProvider<
          FetchFlashcardsUseCase,
          FetchFlashcardsUseCase,
          FetchFlashcardsUseCase
        >
    with $Provider<FetchFlashcardsUseCase> {
  /// [FetchFlashcardsUseCase] provider.
  FetchFlashcardsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchFlashcardsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchFlashcardsUseCaseHash();

  @$internal
  @override
  $ProviderElement<FetchFlashcardsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchFlashcardsUseCase create(Ref ref) {
    return fetchFlashcardsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchFlashcardsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchFlashcardsUseCase>(value),
    );
  }
}

String _$fetchFlashcardsUseCaseHash() =>
    r'19f45230824eb75a4963ed24d4a9eb260786bddd';
