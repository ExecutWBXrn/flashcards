// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [DeckDs] provider.

@ProviderFor(deckDs)
final deckDsProvider = DeckDsProvider._();

/// [DeckDs] provider.

final class DeckDsProvider extends $FunctionalProvider<DeckDs, DeckDs, DeckDs>
    with $Provider<DeckDs> {
  /// [DeckDs] provider.
  DeckDsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deckDsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deckDsHash();

  @$internal
  @override
  $ProviderElement<DeckDs> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeckDs create(Ref ref) {
    return deckDs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeckDs value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeckDs>(value),
    );
  }
}

String _$deckDsHash() => r'be92ad3c5c28c61f23976a1855ff23518bb87dea';

/// [DeckRepo] provider.

@ProviderFor(deckRepo)
final deckRepoProvider = DeckRepoProvider._();

/// [DeckRepo] provider.

final class DeckRepoProvider
    extends $FunctionalProvider<DeckRepo, DeckRepo, DeckRepo>
    with $Provider<DeckRepo> {
  /// [DeckRepo] provider.
  DeckRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deckRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deckRepoHash();

  @$internal
  @override
  $ProviderElement<DeckRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeckRepo create(Ref ref) {
    return deckRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeckRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeckRepo>(value),
    );
  }
}

String _$deckRepoHash() => r'8949411d78803959e4ec25665ccf94040472994e';

/// [FlashcardDs] provider.

@ProviderFor(flashcardDs)
final flashcardDsProvider = FlashcardDsProvider._();

/// [FlashcardDs] provider.

final class FlashcardDsProvider
    extends $FunctionalProvider<FlashcardDs, FlashcardDs, FlashcardDs>
    with $Provider<FlashcardDs> {
  /// [FlashcardDs] provider.
  FlashcardDsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flashcardDsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flashcardDsHash();

  @$internal
  @override
  $ProviderElement<FlashcardDs> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlashcardDs create(Ref ref) {
    return flashcardDs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlashcardDs value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlashcardDs>(value),
    );
  }
}

String _$flashcardDsHash() => r'0290037da754192376c0c68ab31c3e52e0fc0c32';

/// [FlashcardRepo] provider.

@ProviderFor(flashcardRepo)
final flashcardRepoProvider = FlashcardRepoProvider._();

/// [FlashcardRepo] provider.

final class FlashcardRepoProvider
    extends $FunctionalProvider<FlashcardRepo, FlashcardRepo, FlashcardRepo>
    with $Provider<FlashcardRepo> {
  /// [FlashcardRepo] provider.
  FlashcardRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flashcardRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flashcardRepoHash();

  @$internal
  @override
  $ProviderElement<FlashcardRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlashcardRepo create(Ref ref) {
    return flashcardRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlashcardRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlashcardRepo>(value),
    );
  }
}

String _$flashcardRepoHash() => r'2cad14aecd2144de86d4b4774e8eb818e25e6a0d';

/// [CreateDeckUseCase] provider.

@ProviderFor(createDeckUseCase)
final createDeckUseCaseProvider = CreateDeckUseCaseProvider._();

/// [CreateDeckUseCase] provider.

final class CreateDeckUseCaseProvider
    extends
        $FunctionalProvider<
          CreateDeckUseCase,
          CreateDeckUseCase,
          CreateDeckUseCase
        >
    with $Provider<CreateDeckUseCase> {
  /// [CreateDeckUseCase] provider.
  CreateDeckUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createDeckUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createDeckUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateDeckUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateDeckUseCase create(Ref ref) {
    return createDeckUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateDeckUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateDeckUseCase>(value),
    );
  }
}

String _$createDeckUseCaseHash() => r'4ec65adcdc415ac7c42fcb920a8e1cf6a380b6e7';

/// [FetchDecksUseCase] provider.

@ProviderFor(fetchDecksUseCase)
final fetchDecksUseCaseProvider = FetchDecksUseCaseProvider._();

/// [FetchDecksUseCase] provider.

final class FetchDecksUseCaseProvider
    extends
        $FunctionalProvider<
          FetchDecksUseCase,
          FetchDecksUseCase,
          FetchDecksUseCase
        >
    with $Provider<FetchDecksUseCase> {
  /// [FetchDecksUseCase] provider.
  FetchDecksUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchDecksUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchDecksUseCaseHash();

  @$internal
  @override
  $ProviderElement<FetchDecksUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchDecksUseCase create(Ref ref) {
    return fetchDecksUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchDecksUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchDecksUseCase>(value),
    );
  }
}

String _$fetchDecksUseCaseHash() => r'a78efda12d9c867af19e6b5dceb2a6cb9cc5fdfc';

/// [FetchDecksByIdViaStreamUseCase] provider.

@ProviderFor(fetchDecksByIdViaStreamUseCase)
final fetchDecksByIdViaStreamUseCaseProvider =
    FetchDecksByIdViaStreamUseCaseProvider._();

/// [FetchDecksByIdViaStreamUseCase] provider.

final class FetchDecksByIdViaStreamUseCaseProvider
    extends
        $FunctionalProvider<
          FetchDecksByIdViaStreamUseCase,
          FetchDecksByIdViaStreamUseCase,
          FetchDecksByIdViaStreamUseCase
        >
    with $Provider<FetchDecksByIdViaStreamUseCase> {
  /// [FetchDecksByIdViaStreamUseCase] provider.
  FetchDecksByIdViaStreamUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchDecksByIdViaStreamUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchDecksByIdViaStreamUseCaseHash();

  @$internal
  @override
  $ProviderElement<FetchDecksByIdViaStreamUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchDecksByIdViaStreamUseCase create(Ref ref) {
    return fetchDecksByIdViaStreamUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchDecksByIdViaStreamUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchDecksByIdViaStreamUseCase>(
        value,
      ),
    );
  }
}

String _$fetchDecksByIdViaStreamUseCaseHash() =>
    r'9f34f26d51cbae2c8256c98254e3c9fb821c9792';

/// [UpdateDeckUseCase] provider.

@ProviderFor(updateDeckUseCase)
final updateDeckUseCaseProvider = UpdateDeckUseCaseProvider._();

/// [UpdateDeckUseCase] provider.

final class UpdateDeckUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateDeckUseCase,
          UpdateDeckUseCase,
          UpdateDeckUseCase
        >
    with $Provider<UpdateDeckUseCase> {
  /// [UpdateDeckUseCase] provider.
  UpdateDeckUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateDeckUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateDeckUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateDeckUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateDeckUseCase create(Ref ref) {
    return updateDeckUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateDeckUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateDeckUseCase>(value),
    );
  }
}

String _$updateDeckUseCaseHash() => r'f1d302d7e169b4b07a48fadb529874a4fce6afe2';

/// [DeleteDeckUseCase] provider.

@ProviderFor(deleteDeckUseCase)
final deleteDeckUseCaseProvider = DeleteDeckUseCaseProvider._();

/// [DeleteDeckUseCase] provider.

final class DeleteDeckUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteDeckUseCase,
          DeleteDeckUseCase,
          DeleteDeckUseCase
        >
    with $Provider<DeleteDeckUseCase> {
  /// [DeleteDeckUseCase] provider.
  DeleteDeckUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteDeckUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteDeckUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteDeckUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteDeckUseCase create(Ref ref) {
    return deleteDeckUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteDeckUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteDeckUseCase>(value),
    );
  }
}

String _$deleteDeckUseCaseHash() => r'ab55ad29cd2d7d72a2d3f9aca9c579f5ac07f61d';

/// [DeleteDecksUseCase] provider.

@ProviderFor(deleteDecksUseCase)
final deleteDecksUseCaseProvider = DeleteDecksUseCaseProvider._();

/// [DeleteDecksUseCase] provider.

final class DeleteDecksUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteDecksUseCase,
          DeleteDecksUseCase,
          DeleteDecksUseCase
        >
    with $Provider<DeleteDecksUseCase> {
  /// [DeleteDecksUseCase] provider.
  DeleteDecksUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteDecksUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteDecksUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteDecksUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteDecksUseCase create(Ref ref) {
    return deleteDecksUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteDecksUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteDecksUseCase>(value),
    );
  }
}

String _$deleteDecksUseCaseHash() =>
    r'2c4503e683150b0c448ce07a3a4c54e4a97b84bf';

/// [MoveDeckUseCase] provider.

@ProviderFor(moveDeckUseCase)
final moveDeckUseCaseProvider = MoveDeckUseCaseProvider._();

/// [MoveDeckUseCase] provider.

final class MoveDeckUseCaseProvider
    extends
        $FunctionalProvider<MoveDeckUseCase, MoveDeckUseCase, MoveDeckUseCase>
    with $Provider<MoveDeckUseCase> {
  /// [MoveDeckUseCase] provider.
  MoveDeckUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moveDeckUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moveDeckUseCaseHash();

  @$internal
  @override
  $ProviderElement<MoveDeckUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MoveDeckUseCase create(Ref ref) {
    return moveDeckUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoveDeckUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoveDeckUseCase>(value),
    );
  }
}

String _$moveDeckUseCaseHash() => r'51d98a875b6ac121fcfb3fdc479cfd8846d8a1b9';

/// [FetchDeckByIdUseCase] provider.

@ProviderFor(fetchDeckByIdUseCase)
final fetchDeckByIdUseCaseProvider = FetchDeckByIdUseCaseProvider._();

/// [FetchDeckByIdUseCase] provider.

final class FetchDeckByIdUseCaseProvider
    extends
        $FunctionalProvider<
          FetchDeckByIdUseCase,
          FetchDeckByIdUseCase,
          FetchDeckByIdUseCase
        >
    with $Provider<FetchDeckByIdUseCase> {
  /// [FetchDeckByIdUseCase] provider.
  FetchDeckByIdUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchDeckByIdUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchDeckByIdUseCaseHash();

  @$internal
  @override
  $ProviderElement<FetchDeckByIdUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchDeckByIdUseCase create(Ref ref) {
    return fetchDeckByIdUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchDeckByIdUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchDeckByIdUseCase>(value),
    );
  }
}

String _$fetchDeckByIdUseCaseHash() =>
    r'92b6b4c6526e7aa3e507d3e573e1c95c229c5a1f';

/// [CreateFlashcardUseCase] provider.

@ProviderFor(createFlashcardUseCase)
final createFlashcardUseCaseProvider = CreateFlashcardUseCaseProvider._();

/// [CreateFlashcardUseCase] provider.

final class CreateFlashcardUseCaseProvider
    extends
        $FunctionalProvider<
          CreateFlashcardUseCase,
          CreateFlashcardUseCase,
          CreateFlashcardUseCase
        >
    with $Provider<CreateFlashcardUseCase> {
  /// [CreateFlashcardUseCase] provider.
  CreateFlashcardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createFlashcardUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createFlashcardUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateFlashcardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateFlashcardUseCase create(Ref ref) {
    return createFlashcardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateFlashcardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateFlashcardUseCase>(value),
    );
  }
}

String _$createFlashcardUseCaseHash() =>
    r'f45211198203d0cb07cc7e6af8a88c6d5232a4ec';

/// [FetchFlashcardsByIdViaStream] provider.

@ProviderFor(fetchFlashcardsByIdViaStream)
final fetchFlashcardsByIdViaStreamProvider =
    FetchFlashcardsByIdViaStreamProvider._();

/// [FetchFlashcardsByIdViaStream] provider.

final class FetchFlashcardsByIdViaStreamProvider
    extends
        $FunctionalProvider<
          FetchFlashcardsByIdViaStream,
          FetchFlashcardsByIdViaStream,
          FetchFlashcardsByIdViaStream
        >
    with $Provider<FetchFlashcardsByIdViaStream> {
  /// [FetchFlashcardsByIdViaStream] provider.
  FetchFlashcardsByIdViaStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchFlashcardsByIdViaStreamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchFlashcardsByIdViaStreamHash();

  @$internal
  @override
  $ProviderElement<FetchFlashcardsByIdViaStream> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FetchFlashcardsByIdViaStream create(Ref ref) {
    return fetchFlashcardsByIdViaStream(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FetchFlashcardsByIdViaStream value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FetchFlashcardsByIdViaStream>(value),
    );
  }
}

String _$fetchFlashcardsByIdViaStreamHash() =>
    r'76029dced4bbc6ae9a86d5ab3b5b13bd40a0f062';

/// [UpdateFlashcardUseCase] provider.

@ProviderFor(updateFlashcardUseCase)
final updateFlashcardUseCaseProvider = UpdateFlashcardUseCaseProvider._();

/// [UpdateFlashcardUseCase] provider.

final class UpdateFlashcardUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateFlashcardUseCase,
          UpdateFlashcardUseCase,
          UpdateFlashcardUseCase
        >
    with $Provider<UpdateFlashcardUseCase> {
  /// [UpdateFlashcardUseCase] provider.
  UpdateFlashcardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateFlashcardUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateFlashcardUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateFlashcardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateFlashcardUseCase create(Ref ref) {
    return updateFlashcardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateFlashcardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateFlashcardUseCase>(value),
    );
  }
}

String _$updateFlashcardUseCaseHash() =>
    r'a9bb4a4ab3732779d4051a90b4b24f84c9b17c6f';

/// [MoveFlashcardUseCase] provider.

@ProviderFor(moveFlashcardUseCase)
final moveFlashcardUseCaseProvider = MoveFlashcardUseCaseProvider._();

/// [MoveFlashcardUseCase] provider.

final class MoveFlashcardUseCaseProvider
    extends
        $FunctionalProvider<
          MoveFlashcardUseCase,
          MoveFlashcardUseCase,
          MoveFlashcardUseCase
        >
    with $Provider<MoveFlashcardUseCase> {
  /// [MoveFlashcardUseCase] provider.
  MoveFlashcardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moveFlashcardUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moveFlashcardUseCaseHash();

  @$internal
  @override
  $ProviderElement<MoveFlashcardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MoveFlashcardUseCase create(Ref ref) {
    return moveFlashcardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoveFlashcardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoveFlashcardUseCase>(value),
    );
  }
}

String _$moveFlashcardUseCaseHash() =>
    r'8824aa38e720781ff2f1c909780f5638980420a2';

/// [DeleteFlashcardsUseCase] provider.

@ProviderFor(deleteFlashcardsUseCase)
final deleteFlashcardsUseCaseProvider = DeleteFlashcardsUseCaseProvider._();

/// [DeleteFlashcardsUseCase] provider.

final class DeleteFlashcardsUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteFlashcardsUseCase,
          DeleteFlashcardsUseCase,
          DeleteFlashcardsUseCase
        >
    with $Provider<DeleteFlashcardsUseCase> {
  /// [DeleteFlashcardsUseCase] provider.
  DeleteFlashcardsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteFlashcardsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteFlashcardsUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteFlashcardsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteFlashcardsUseCase create(Ref ref) {
    return deleteFlashcardsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteFlashcardsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteFlashcardsUseCase>(value),
    );
  }
}

String _$deleteFlashcardsUseCaseHash() =>
    r'4349d3427b34e36ca449a24a2ceaca80c29b1d1e';
