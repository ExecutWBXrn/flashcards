// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recall_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recallGameNotifierHash() =>
    r'fdf17b8399ed0fb2c04584554ab5f7fffb5a8628';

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

abstract class _$RecallGameNotifier
    extends BuildlessAutoDisposeNotifier<RecallGameEntity> {
  late final GameEntity game;
  late final DeckEntity deck;
  late final GameModeEnum gameMode;
  late final GameEntity? gameDummy;

  RecallGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
}

/// Connect game notifier.
///
/// Copied from [RecallGameNotifier].
@ProviderFor(RecallGameNotifier)
const recallGameNotifierProvider = RecallGameNotifierFamily();

/// Connect game notifier.
///
/// Copied from [RecallGameNotifier].
class RecallGameNotifierFamily extends Family<RecallGameEntity> {
  /// Connect game notifier.
  ///
  /// Copied from [RecallGameNotifier].
  const RecallGameNotifierFamily();

  /// Connect game notifier.
  ///
  /// Copied from [RecallGameNotifier].
  RecallGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) {
    return RecallGameNotifierProvider(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  RecallGameNotifierProvider getProviderOverride(
    covariant RecallGameNotifierProvider provider,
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
  String? get name => r'recallGameNotifierProvider';
}

/// Connect game notifier.
///
/// Copied from [RecallGameNotifier].
class RecallGameNotifierProvider
    extends
        AutoDisposeNotifierProviderImpl<RecallGameNotifier, RecallGameEntity> {
  /// Connect game notifier.
  ///
  /// Copied from [RecallGameNotifier].
  RecallGameNotifierProvider(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) : this._internal(
         () => RecallGameNotifier()
           ..game = game
           ..deck = deck
           ..gameMode = gameMode
           ..gameDummy = gameDummy,
         from: recallGameNotifierProvider,
         name: r'recallGameNotifierProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$recallGameNotifierHash,
         dependencies: RecallGameNotifierFamily._dependencies,
         allTransitiveDependencies:
             RecallGameNotifierFamily._allTransitiveDependencies,
         game: game,
         deck: deck,
         gameMode: gameMode,
         gameDummy: gameDummy,
       );

  RecallGameNotifierProvider._internal(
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
  RecallGameEntity runNotifierBuild(covariant RecallGameNotifier notifier) {
    return notifier.build(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  Override overrideWith(RecallGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: RecallGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<RecallGameNotifier, RecallGameEntity>
  createElement() {
    return _RecallGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecallGameNotifierProvider &&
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
mixin RecallGameNotifierRef
    on AutoDisposeNotifierProviderRef<RecallGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;

  /// The parameter `deck` of this provider.
  DeckEntity get deck;

  /// The parameter `gameMode` of this provider.
  GameModeEnum get gameMode;

  /// The parameter `gameDummy` of this provider.
  GameEntity? get gameDummy;
}

class _RecallGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<RecallGameNotifier, RecallGameEntity>
    with RecallGameNotifierRef {
  _RecallGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as RecallGameNotifierProvider).game;
  @override
  DeckEntity get deck => (origin as RecallGameNotifierProvider).deck;
  @override
  GameModeEnum get gameMode => (origin as RecallGameNotifierProvider).gameMode;
  @override
  GameEntity? get gameDummy => (origin as RecallGameNotifierProvider).gameDummy;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
