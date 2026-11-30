// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flashcard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Controller that defines states of CUD flashcard operations.

@ProviderFor(FlashcardControllerNotifier)
final flashcardControllerProvider = FlashcardControllerNotifierProvider._();

/// Controller that defines states of CUD flashcard operations.
final class FlashcardControllerNotifierProvider
    extends $NotifierProvider<FlashcardControllerNotifier, FlashcardState> {
  /// Controller that defines states of CUD flashcard operations.
  FlashcardControllerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flashcardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flashcardControllerNotifierHash();

  @$internal
  @override
  FlashcardControllerNotifier create() => FlashcardControllerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlashcardState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlashcardState>(value),
    );
  }
}

String _$flashcardControllerNotifierHash() =>
    r'402795e324578823a81ff2040e8ea169e06f14c5';

/// Controller that defines states of CUD flashcard operations.

abstract class _$FlashcardControllerNotifier extends $Notifier<FlashcardState> {
  FlashcardState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FlashcardState, FlashcardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FlashcardState, FlashcardState>,
              FlashcardState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
