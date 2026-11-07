// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$connectGameNotifierHash() =>
    r'b45deda645282b66032e6573b03ae364d4636d72';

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

  ConnectGameEntity build(GameEntity game);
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
  ConnectGameNotifierProvider call(GameEntity game) {
    return ConnectGameNotifierProvider(game);
  }

  @override
  ConnectGameNotifierProvider getProviderOverride(
    covariant ConnectGameNotifierProvider provider,
  ) {
    return call(provider.game);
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
  ConnectGameNotifierProvider(GameEntity game)
    : this._internal(
        () => ConnectGameNotifier()..game = game,
        from: connectGameNotifierProvider,
        name: r'connectGameNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$connectGameNotifierHash,
        dependencies: ConnectGameNotifierFamily._dependencies,
        allTransitiveDependencies:
            ConnectGameNotifierFamily._allTransitiveDependencies,
        game: game,
      );

  ConnectGameNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.game,
  }) : super.internal();

  final GameEntity game;

  @override
  ConnectGameEntity runNotifierBuild(covariant ConnectGameNotifier notifier) {
    return notifier.build(game);
  }

  @override
  Override overrideWith(ConnectGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ConnectGameNotifierProvider._internal(
        () => create()..game = game,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        game: game,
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
    return other is ConnectGameNotifierProvider && other.game == game;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, game.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ConnectGameNotifierRef
    on AutoDisposeNotifierProviderRef<ConnectGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;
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
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
