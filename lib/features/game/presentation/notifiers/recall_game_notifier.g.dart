// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recall_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Connect game notifier.

@ProviderFor(RecallGameNotifier)
final recallGameProvider = RecallGameNotifierFamily._();

/// Connect game notifier.
final class RecallGameNotifierProvider
    extends $NotifierProvider<RecallGameNotifier, RecallGameEntity> {
  /// Connect game notifier.
  RecallGameNotifierProvider._({
    required RecallGameNotifierFamily super.from,
    required (
      GameEntity, {
      DeckEntity deck,
      GameModeEnum gameMode,
      GameEntity? gameDummy,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'recallGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recallGameNotifierHash();

  @override
  String toString() {
    return r'recallGameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  RecallGameNotifier create() => RecallGameNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecallGameEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecallGameEntity>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RecallGameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recallGameNotifierHash() =>
    r'4f87bb62f613840cfb6e531cabd6e21a8eda9eff';

/// Connect game notifier.

final class RecallGameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          RecallGameNotifier,
          RecallGameEntity,
          RecallGameEntity,
          RecallGameEntity,
          (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          })
        > {
  RecallGameNotifierFamily._()
    : super(
        retry: null,
        name: r'recallGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Connect game notifier.

  RecallGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) => RecallGameNotifierProvider._(
    argument: (game, deck: deck, gameMode: gameMode, gameDummy: gameDummy),
    from: this,
  );

  @override
  String toString() => r'recallGameProvider';
}

/// Connect game notifier.

abstract class _$RecallGameNotifier extends $Notifier<RecallGameEntity> {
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

  RecallGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RecallGameEntity, RecallGameEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecallGameEntity, RecallGameEntity>,
              RecallGameEntity,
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
