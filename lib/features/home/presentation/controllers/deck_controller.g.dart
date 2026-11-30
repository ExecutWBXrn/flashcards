// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Controller that defines states of CUD deck operations.

@ProviderFor(DeckControllerNotifier)
final deckControllerProvider = DeckControllerNotifierProvider._();

/// Controller that defines states of CUD deck operations.
final class DeckControllerNotifierProvider
    extends $NotifierProvider<DeckControllerNotifier, DeckState> {
  /// Controller that defines states of CUD deck operations.
  DeckControllerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deckControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deckControllerNotifierHash();

  @$internal
  @override
  DeckControllerNotifier create() => DeckControllerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeckState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeckState>(value),
    );
  }
}

String _$deckControllerNotifierHash() =>
    r'905bfd1c09d0933ab497070bbddd633a81e20024';

/// Controller that defines states of CUD deck operations.

abstract class _$DeckControllerNotifier extends $Notifier<DeckState> {
  DeckState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeckState, DeckState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeckState, DeckState>,
              DeckState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
