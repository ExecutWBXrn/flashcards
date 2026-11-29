// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'write_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$writeGameNotifierHash() => r'd07e10ba6c5d53827203c2b542334ca0bae364ab';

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

abstract class _$WriteGameNotifier
    extends BuildlessAutoDisposeNotifier<WriteGameEntity> {
  late final GameEntity game;
  late final DeckEntity deck;
  late final GameModeEnum gameMode;
  late final GameEntity? gameDummy;

  WriteGameEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
}

/// Write game notifier.
///
/// Copied from [WriteGameNotifier].
@ProviderFor(WriteGameNotifier)
const writeGameNotifierProvider = WriteGameNotifierFamily();

/// Write game notifier.
///
/// Copied from [WriteGameNotifier].
class WriteGameNotifierFamily extends Family<WriteGameEntity> {
  /// Write game notifier.
  ///
  /// Copied from [WriteGameNotifier].
  const WriteGameNotifierFamily();

  /// Write game notifier.
  ///
  /// Copied from [WriteGameNotifier].
  WriteGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) {
    return WriteGameNotifierProvider(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  WriteGameNotifierProvider getProviderOverride(
    covariant WriteGameNotifierProvider provider,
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
  String? get name => r'writeGameNotifierProvider';
}

/// Write game notifier.
///
/// Copied from [WriteGameNotifier].
class WriteGameNotifierProvider
    extends
        AutoDisposeNotifierProviderImpl<WriteGameNotifier, WriteGameEntity> {
  /// Write game notifier.
  ///
  /// Copied from [WriteGameNotifier].
  WriteGameNotifierProvider(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) : this._internal(
         () => WriteGameNotifier()
           ..game = game
           ..deck = deck
           ..gameMode = gameMode
           ..gameDummy = gameDummy,
         from: writeGameNotifierProvider,
         name: r'writeGameNotifierProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$writeGameNotifierHash,
         dependencies: WriteGameNotifierFamily._dependencies,
         allTransitiveDependencies:
             WriteGameNotifierFamily._allTransitiveDependencies,
         game: game,
         deck: deck,
         gameMode: gameMode,
         gameDummy: gameDummy,
       );

  WriteGameNotifierProvider._internal(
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
  WriteGameEntity runNotifierBuild(covariant WriteGameNotifier notifier) {
    return notifier.build(
      game,
      deck: deck,
      gameMode: gameMode,
      gameDummy: gameDummy,
    );
  }

  @override
  Override overrideWith(WriteGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: WriteGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<WriteGameNotifier, WriteGameEntity>
  createElement() {
    return _WriteGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WriteGameNotifierProvider &&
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
mixin WriteGameNotifierRef on AutoDisposeNotifierProviderRef<WriteGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;

  /// The parameter `deck` of this provider.
  DeckEntity get deck;

  /// The parameter `gameMode` of this provider.
  GameModeEnum get gameMode;

  /// The parameter `gameDummy` of this provider.
  GameEntity? get gameDummy;
}

class _WriteGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<WriteGameNotifier, WriteGameEntity>
    with WriteGameNotifierRef {
  _WriteGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as WriteGameNotifierProvider).game;
  @override
  DeckEntity get deck => (origin as WriteGameNotifierProvider).deck;
  @override
  GameModeEnum get gameMode => (origin as WriteGameNotifierProvider).gameMode;
  @override
  GameEntity? get gameDummy => (origin as WriteGameNotifierProvider).gameDummy;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
