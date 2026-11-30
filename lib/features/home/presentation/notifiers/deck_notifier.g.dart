// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifier of deck.

@ProviderFor(DeckNotifier)
final deckProvider = DeckNotifierFamily._();

/// Notifier of deck.
final class DeckNotifierProvider
    extends $StreamNotifierProvider<DeckNotifier, List<DeckEntity>> {
  /// Notifier of deck.
  DeckNotifierProvider._({
    required DeckNotifierFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'deckProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deckNotifierHash();

  @override
  String toString() {
    return r'deckProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DeckNotifier create() => DeckNotifier();

  @override
  bool operator ==(Object other) {
    return other is DeckNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deckNotifierHash() => r'22b8c0e33e48ab3b2c974e7c3e1f79b518edb3dd';

/// Notifier of deck.

final class DeckNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          DeckNotifier,
          AsyncValue<List<DeckEntity>>,
          List<DeckEntity>,
          Stream<List<DeckEntity>>,
          String?
        > {
  DeckNotifierFamily._()
    : super(
        retry: null,
        name: r'deckProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Notifier of deck.

  DeckNotifierProvider call(String? parentId) =>
      DeckNotifierProvider._(argument: parentId, from: this);

  @override
  String toString() => r'deckProvider';
}

/// Notifier of deck.

abstract class _$DeckNotifier extends $StreamNotifier<List<DeckEntity>> {
  late final _$args = ref.$arg as String?;
  String? get parentId => _$args;

  Stream<List<DeckEntity>> build(String? parentId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<DeckEntity>>, List<DeckEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<DeckEntity>>, List<DeckEntity>>,
              AsyncValue<List<DeckEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
