// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$connectGameNotifierHash() =>
    r'1715b481d55bd01558a1065ec76016032bccdfe6';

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

abstract class _$ConnectGameNotifier
    extends BuildlessAutoDisposeNotifier<ConnectGameEntity> {
  late final GameEntity game;
  late final DeckEntity deck;
  late final GameModeEnum gameMode;
  late final GameEntity? gameDummy;

  ConnectGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
}

/// Connect game notifier.
///
/// Copied from [ConnectGameNotifier].
@ProviderFor(ConnectGameNotifier)
const connectGameNotifierProvider = ConnectGameNotifierFamily();

/// Connect game notifier.
///
/// Copied from [ConnectGameNotifier].
class ConnectGameNotifierFamily extends Family<ConnectGameEntity> {
  /// Connect game notifier.
  ///
  /// Copied from [ConnectGameNotifier].
  const ConnectGameNotifierFamily();

  /// Connect game notifier.
  ///
  /// Copied from [ConnectGameNotifier].
  ConnectGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) {
    return ConnectGameNotifierProvider(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  ConnectGameNotifierProvider getProviderOverride(
    covariant ConnectGameNotifierProvider provider,
  ) {
    return call(
      provider.game,
      deck: provider.deck,
      gameMode: provider.gameMode,
      gameDummy: provider.gameDummy,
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
  String? get name => r'connectGameNotifierProvider';
}

/// Connect game notifier.
///
/// Copied from [ConnectGameNotifier].
class ConnectGameNotifierProvider
    extends
        AutoDisposeNotifierProviderImpl<
          ConnectGameNotifier,
          ConnectGameEntity
        > {
  /// Connect game notifier.
  ///
  /// Copied from [ConnectGameNotifier].
  ConnectGameNotifierProvider(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) : this._internal(
         () => ConnectGameNotifier()
           ..game = game
           ..deck = deck
           ..gameMode = gameMode
           ..gameDummy = gameDummy,
         from: connectGameNotifierProvider,
         name: r'connectGameNotifierProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$connectGameNotifierHash,
         dependencies: ConnectGameNotifierFamily._dependencies,
         allTransitiveDependencies:
             ConnectGameNotifierFamily._allTransitiveDependencies,
         game: game,
         deck: deck,
         gameMode: gameMode,
         gameDummy: gameDummy,
       );

  ConnectGameNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.game,
    required this.deck,
    required this.gameMode,
    required this.gameDummy,
  }) : super.internal();

  final GameEntity game;
  final DeckEntity deck;
  final GameModeEnum gameMode;
  final GameEntity? gameDummy;

  @override
  ConnectGameEntity runNotifierBuild(covariant ConnectGameNotifier notifier) {
    return notifier.build(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  Override overrideWith(ConnectGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ConnectGameNotifierProvider._internal(
        () => create()
          ..game = game
          ..deck = deck
          ..gameMode = gameMode
          ..gameDummy = gameDummy,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        game: game,
        deck: deck,
        gameMode: gameMode,
        gameDummy: gameDummy,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ConnectGameNotifier, ConnectGameEntity>
  createElement() {
    return _ConnectGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConnectGameNotifierProvider &&
        other.game == game &&
        other.deck == deck &&
        other.gameMode == gameMode &&
        other.gameDummy == gameDummy;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, game.hashCode);
    hash = _SystemHash.combine(hash, deck.hashCode);
    hash = _SystemHash.combine(hash, gameMode.hashCode);
    hash = _SystemHash.combine(hash, gameDummy.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ConnectGameNotifierRef
    on AutoDisposeNotifierProviderRef<ConnectGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;

  /// The parameter `deck` of this provider.
  DeckEntity get deck;

  /// The parameter `gameMode` of this provider.
  GameModeEnum get gameMode;

  /// The parameter `gameDummy` of this provider.
  GameEntity? get gameDummy;
}

class _ConnectGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<
          ConnectGameNotifier,
          ConnectGameEntity
        >
    with ConnectGameNotifierRef {
  _ConnectGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as ConnectGameNotifierProvider).game;
  @override
  DeckEntity get deck => (origin as ConnectGameNotifierProvider).deck;
  @override
  GameModeEnum get gameMode => (origin as ConnectGameNotifierProvider).gameMode;
  @override
  GameEntity? get gameDummy =>
      (origin as ConnectGameNotifierProvider).gameDummy;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
