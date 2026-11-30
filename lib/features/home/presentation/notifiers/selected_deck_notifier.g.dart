// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_deck_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [SelectedDeckNotifier] provider.

@ProviderFor(SelectedDeckNotifier)
final selectedDeckProvider = SelectedDeckNotifierProvider._();

/// [SelectedDeckNotifier] provider.
final class SelectedDeckNotifierProvider
    extends $NotifierProvider<SelectedDeckNotifier, Set<DeckEntity>> {
  /// [SelectedDeckNotifier] provider.
  SelectedDeckNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDeckProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDeckNotifierHash();

  @$internal
  @override
  SelectedDeckNotifier create() => SelectedDeckNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<DeckEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<DeckEntity>>(value),
    );
  }
}

String _$selectedDeckNotifierHash() =>
    r'394c6a4a6154a43ad30bda0ae49a026104187466';

/// [SelectedDeckNotifier] provider.

abstract class _$SelectedDeckNotifier extends $Notifier<Set<DeckEntity>> {
  Set<DeckEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<DeckEntity>, Set<DeckEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<DeckEntity>, Set<DeckEntity>>,
              Set<DeckEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
