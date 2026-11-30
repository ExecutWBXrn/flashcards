// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_deck_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Current deck notifier.

@ProviderFor(CurrentDeckNotifier)
final currentDeckProvider = CurrentDeckNotifierProvider._();

/// Current deck notifier.
final class CurrentDeckNotifierProvider
    extends $NotifierProvider<CurrentDeckNotifier, DeckEntity?> {
  /// Current deck notifier.
  CurrentDeckNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentDeckProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentDeckNotifierHash();

  @$internal
  @override
  CurrentDeckNotifier create() => CurrentDeckNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeckEntity? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeckEntity?>(value),
    );
  }
}

String _$currentDeckNotifierHash() =>
    r'f6af4ab03fa81482f883d03fd32832b5f5e51acd';

/// Current deck notifier.

abstract class _$CurrentDeckNotifier extends $Notifier<DeckEntity?> {
  DeckEntity? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeckEntity?, DeckEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeckEntity?, DeckEntity?>,
              DeckEntity?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
