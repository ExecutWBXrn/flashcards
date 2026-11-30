// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'write_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Write game notifier.

@ProviderFor(WriteGameNotifier)
final writeGameProvider = WriteGameNotifierFamily._();

/// Write game notifier.
final class WriteGameNotifierProvider
    extends $NotifierProvider<WriteGameNotifier, WriteGameEntity> {
  /// Write game notifier.
  WriteGameNotifierProvider._({
    required WriteGameNotifierFamily super.from,
    required (
      GameEntity, {
      DeckEntity deck,
      GameModeEnum gameMode,
      GameEntity? gameDummy,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'writeGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$writeGameNotifierHash();

  @override
  String toString() {
    return r'writeGameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  WriteGameNotifier create() => WriteGameNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WriteGameEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WriteGameEntity>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WriteGameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$writeGameNotifierHash() => r'6659a39d403e8cef09a3fc251ff2acdded6f5b57';

/// Write game notifier.

final class WriteGameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WriteGameNotifier,
          WriteGameEntity,
          WriteGameEntity,
          WriteGameEntity,
          (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          })
        > {
  WriteGameNotifierFamily._()
    : super(
        retry: null,
        name: r'writeGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Write game notifier.

  WriteGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) => WriteGameNotifierProvider._(
    argument: (game, deck: deck, gameMode: gameMode, gameDummy: gameDummy),
    from: this,
  );

  @override
  String toString() => r'writeGameProvider';
}

/// Write game notifier.

abstract class _$WriteGameNotifier extends $Notifier<WriteGameEntity> {
  late final _$args =
      ref.$arg
          as (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          });
  GameEntity get game => _$args.$1;
  DeckEntity get deck => _$args.deck;
  GameModeEnum get gameMode => _$args.gameMode;
  GameEntity? get gameDummy => _$args.gameDummy;

  WriteGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WriteGameEntity, WriteGameEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WriteGameEntity, WriteGameEntity>,
              WriteGameEntity,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(
        _$args.$1,
        deck: _$args.deck,
        gameMode: _$args.gameMode,
        gameDummy: _$args.gameDummy,
      ),
    );
  }
}
