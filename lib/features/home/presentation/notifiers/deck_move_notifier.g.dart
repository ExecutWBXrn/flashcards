// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_move_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [DeckMoveNotifier] notifies fetched decks.

@ProviderFor(DeckMoveNotifier)
final deckMoveProvider = DeckMoveNotifierProvider._();

/// [DeckMoveNotifier] notifies fetched decks.
final class DeckMoveNotifierProvider
    extends $AsyncNotifierProvider<DeckMoveNotifier, DeckMoveEntity> {
  /// [DeckMoveNotifier] notifies fetched decks.
  DeckMoveNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deckMoveProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deckMoveNotifierHash();

  @$internal
  @override
  DeckMoveNotifier create() => DeckMoveNotifier();
}

String _$deckMoveNotifierHash() => r'488b0253f56700159c319035d0740bac913cd52c';

/// [DeckMoveNotifier] notifies fetched decks.

abstract class _$DeckMoveNotifier extends $AsyncNotifier<DeckMoveEntity> {
  FutureOr<DeckMoveEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DeckMoveEntity>, DeckMoveEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DeckMoveEntity>, DeckMoveEntity>,
              AsyncValue<DeckMoveEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
