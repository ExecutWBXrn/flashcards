// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initial_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$initialGameNotifierHash() =>
    r'5172740fe1bbd4e9c020f02e4eb3629e02eefab3';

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

abstract class _$InitialGameNotifier
    extends BuildlessAutoDisposeNotifier<InitialGameEntity> {
  late final GameEntity game;

  InitialGameEntity build(GameEntity game);
}

/// Initial game notifier.
///
/// Copied from [InitialGameNotifier].
@ProviderFor(InitialGameNotifier)
const initialGameNotifierProvider = InitialGameNotifierFamily();

/// Initial game notifier.
///
/// Copied from [InitialGameNotifier].
class InitialGameNotifierFamily extends Family<InitialGameEntity> {
  /// Initial game notifier.
  ///
  /// Copied from [InitialGameNotifier].
  const InitialGameNotifierFamily();

  /// Initial game notifier.
  ///
  /// Copied from [InitialGameNotifier].
  InitialGameNotifierProvider call(GameEntity game) {
    return InitialGameNotifierProvider(game);
  }

  @override
  InitialGameNotifierProvider getProviderOverride(
    covariant InitialGameNotifierProvider provider,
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
  String? get name => r'initialGameNotifierProvider';
}

/// Initial game notifier.
///
/// Copied from [InitialGameNotifier].
class InitialGameNotifierProvider
    extends
        AutoDisposeNotifierProviderImpl<
          InitialGameNotifier,
          InitialGameEntity
        > {
  /// Initial game notifier.
  ///
  /// Copied from [InitialGameNotifier].
  InitialGameNotifierProvider(GameEntity game)
    : this._internal(
        () => InitialGameNotifier()..game = game,
        from: initialGameNotifierProvider,
        name: r'initialGameNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$initialGameNotifierHash,
        dependencies: InitialGameNotifierFamily._dependencies,
        allTransitiveDependencies:
            InitialGameNotifierFamily._allTransitiveDependencies,
        game: game,
      );

  InitialGameNotifierProvider._internal(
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
  InitialGameEntity runNotifierBuild(covariant InitialGameNotifier notifier) {
    return notifier.build(game);
  }

  @override
  Override overrideWith(InitialGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: InitialGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<InitialGameNotifier, InitialGameEntity>
  createElement() {
    return _InitialGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is InitialGameNotifierProvider && other.game == game;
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
mixin InitialGameNotifierRef
    on AutoDisposeNotifierProviderRef<InitialGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;
}

class _InitialGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<
          InitialGameNotifier,
          InitialGameEntity
        >
    with InitialGameNotifierRef {
  _InitialGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as InitialGameNotifierProvider).game;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
