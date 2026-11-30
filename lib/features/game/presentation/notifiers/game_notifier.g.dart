// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Game notifier state.

@ProviderFor(GameNotifier)
final gameProvider = GameNotifierFamily._();

/// Game notifier state.
final class GameNotifierProvider
    extends $AsyncNotifierProvider<GameNotifier, GameEntity> {
  /// Game notifier state.
  GameNotifierProvider._({
    required GameNotifierFamily super.from,
    required (DeckEntity, {GameEntity? gameEntity, GameModeEnum gameMode})
    super.argument,
  }) : super(
         retry: null,
         name: r'gameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gameNotifierHash();

  @override
  String toString() {
    return r'gameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  GameNotifier create() => GameNotifier();

  @override
  bool operator ==(Object other) {
    return other is GameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gameNotifierHash() => r'f02d8f9e5cdc92ddafaaa5113f6a6bb9ed07dc4f';

/// Game notifier state.

final class GameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          GameNotifier,
          AsyncValue<GameEntity>,
          GameEntity,
          FutureOr<GameEntity>,
          (DeckEntity, {GameEntity? gameEntity, GameModeEnum gameMode})
        > {
  GameNotifierFamily._()
    : super(
        retry: null,
        name: r'gameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Game notifier state.

  GameNotifierProvider call(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  }) => GameNotifierProvider._(
    argument: (deck, gameEntity: gameEntity, gameMode: gameMode),
    from: this,
  );

  @override
  String toString() => r'gameProvider';
}

/// Game notifier state.

abstract class _$GameNotifier extends $AsyncNotifier<GameEntity> {
  late final _$args =
      ref.$arg as (DeckEntity, {GameEntity? gameEntity, GameModeEnum gameMode});
  DeckEntity get deck => _$args.$1;
  GameEntity? get gameEntity => _$args.gameEntity;
  GameModeEnum get gameMode => _$args.gameMode;

  FutureOr<GameEntity> build(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GameEntity>, GameEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GameEntity>, GameEntity>,
              AsyncValue<GameEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(
        _$args.$1,
        gameEntity: _$args.gameEntity,
        gameMode: _$args.gameMode,
      ),
    );
  }
}
