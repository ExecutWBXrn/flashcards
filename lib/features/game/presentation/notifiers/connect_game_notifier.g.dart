// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Connect game notifier.

@ProviderFor(ConnectGameNotifier)
final connectGameProvider = ConnectGameNotifierFamily._();

/// Connect game notifier.
final class ConnectGameNotifierProvider
    extends $NotifierProvider<ConnectGameNotifier, ConnectGameEntity> {
  /// Connect game notifier.
  ConnectGameNotifierProvider._({
    required ConnectGameNotifierFamily super.from,
    required (
      GameEntity, {
      DeckEntity deck,
      GameModeEnum gameMode,
      GameEntity? gameDummy,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'connectGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$connectGameNotifierHash();

  @override
  String toString() {
    return r'connectGameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ConnectGameNotifier create() => ConnectGameNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectGameEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectGameEntity>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ConnectGameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$connectGameNotifierHash() =>
    r'ec7e892832ac2e0c09e48a295a39412ec3a28f10';

/// Connect game notifier.

final class ConnectGameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ConnectGameNotifier,
          ConnectGameEntity,
          ConnectGameEntity,
          ConnectGameEntity,
          (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          })
        > {
  ConnectGameNotifierFamily._()
    : super(
        retry: null,
        name: r'connectGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Connect game notifier.

  ConnectGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) => ConnectGameNotifierProvider._(
    argument: (game, deck: deck, gameMode: gameMode, gameDummy: gameDummy),
    from: this,
  );

  @override
  String toString() => r'connectGameProvider';
}

/// Connect game notifier.

abstract class _$ConnectGameNotifier extends $Notifier<ConnectGameEntity> {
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

  ConnectGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ConnectGameEntity, ConnectGameEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConnectGameEntity, ConnectGameEntity>,
              ConnectGameEntity,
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
