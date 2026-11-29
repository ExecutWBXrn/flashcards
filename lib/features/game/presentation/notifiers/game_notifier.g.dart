// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gameNotifierHash() => r'dc47fce854c3bf33601bff3009431eb99651d5b8';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$GameNotifier
    extends BuildlessAutoDisposeAsyncNotifier<GameEntity> {
  late final DeckEntity deck;
  late final GameEntity? gameEntity;
  late final GameModeEnum gameMode;

  FutureOr<GameEntity> build(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  });
}

/// Game notifier state.
///
/// Copied from [GameNotifier].
@ProviderFor(GameNotifier)
const gameNotifierProvider = GameNotifierFamily();

/// Game notifier state.
///
/// Copied from [GameNotifier].
class GameNotifierFamily extends Family<AsyncValue<GameEntity>> {
  /// Game notifier state.
  ///
  /// Copied from [GameNotifier].
  const GameNotifierFamily();

  /// Game notifier state.
  ///
  /// Copied from [GameNotifier].
  GameNotifierProvider call(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  }) {
    return GameNotifierProvider(
      deck,
      gameEntity: gameEntity,
      gameMode: gameMode,
    );
  }

  @override
  GameNotifierProvider getProviderOverride(
    covariant GameNotifierProvider provider,
  ) {
    return call(
      provider.deck,
      gameEntity: provider.gameEntity,
      gameMode: provider.gameMode,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'gameNotifierProvider';
}

/// Game notifier state.
///
/// Copied from [GameNotifier].
class GameNotifierProvider
    extends AutoDisposeAsyncNotifierProviderImpl<GameNotifier, GameEntity> {
  /// Game notifier state.
  ///
  /// Copied from [GameNotifier].
  GameNotifierProvider(
    DeckEntity deck, {
    GameEntity? gameEntity,
    GameModeEnum gameMode = GameModeEnum.learning,
  }) : this._internal(
         () => GameNotifier()
           ..deck = deck
           ..gameEntity = gameEntity
           ..gameMode = gameMode,
         from: gameNotifierProvider,
         name: r'gameNotifierProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$gameNotifierHash,
         dependencies: GameNotifierFamily._dependencies,
         allTransitiveDependencies:
             GameNotifierFamily._allTransitiveDependencies,
         deck: deck,
         gameEntity: gameEntity,
         gameMode: gameMode,
       );

  GameNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.deck,
    required this.gameEntity,
    required this.gameMode,
  }) : super.internal();

  final DeckEntity deck;
  final GameEntity? gameEntity;
  final GameModeEnum gameMode;

  @override
  FutureOr<GameEntity> runNotifierBuild(covariant GameNotifier notifier) {
    return notifier.build(deck, gameEntity: gameEntity, gameMode: gameMode);
  }

  @override
  Override overrideWith(GameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: GameNotifierProvider._internal(
        () => create()
          ..deck = deck
          ..gameEntity = gameEntity
          ..gameMode = gameMode,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        deck: deck,
        gameEntity: gameEntity,
        gameMode: gameMode,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<GameNotifier, GameEntity>
  createElement() {
    return _GameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GameNotifierProvider &&
        other.deck == deck &&
        other.gameEntity == gameEntity &&
        other.gameMode == gameMode;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, deck.hashCode);
    hash = _SystemHash.combine(hash, gameEntity.hashCode);
    hash = _SystemHash.combine(hash, gameMode.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GameNotifierRef on AutoDisposeAsyncNotifierProviderRef<GameEntity> {
  /// The parameter `deck` of this provider.
  DeckEntity get deck;

  /// The parameter `gameEntity` of this provider.
  GameEntity? get gameEntity;

  /// The parameter `gameMode` of this provider.
  GameModeEnum get gameMode;
}

class _GameNotifierProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<GameNotifier, GameEntity>
    with GameNotifierRef {
  _GameNotifierProviderElement(super.provider);

  @override
  DeckEntity get deck => (origin as GameNotifierProvider).deck;
  @override
  GameEntity? get gameEntity => (origin as GameNotifierProvider).gameEntity;
  @override
  GameModeEnum get gameMode => (origin as GameNotifierProvider).gameMode;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
