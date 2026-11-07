// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guess_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$guessGameNotifierHash() => r'893b1528de1bfd8c54e217dc851e65ec951f4465';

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

abstract class _$GuessGameNotifier
    extends BuildlessAutoDisposeNotifier<GuessEntity> {
  late final GameEntity game;

  GuessEntity build(GameEntity game);
}

/// Guess game notifier.
///
/// Copied from [GuessGameNotifier].
@ProviderFor(GuessGameNotifier)
const guessGameNotifierProvider = GuessGameNotifierFamily();

/// Guess game notifier.
///
/// Copied from [GuessGameNotifier].
class GuessGameNotifierFamily extends Family<GuessEntity> {
  /// Guess game notifier.
  ///
  /// Copied from [GuessGameNotifier].
  const GuessGameNotifierFamily();

  /// Guess game notifier.
  ///
  /// Copied from [GuessGameNotifier].
  GuessGameNotifierProvider call(GameEntity game) {
    return GuessGameNotifierProvider(game);
  }

  @override
  GuessGameNotifierProvider getProviderOverride(
    covariant GuessGameNotifierProvider provider,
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
  String? get name => r'guessGameNotifierProvider';
}

/// Guess game notifier.
///
/// Copied from [GuessGameNotifier].
class GuessGameNotifierProvider
    extends AutoDisposeNotifierProviderImpl<GuessGameNotifier, GuessEntity> {
  /// Guess game notifier.
  ///
  /// Copied from [GuessGameNotifier].
  GuessGameNotifierProvider(GameEntity game)
    : this._internal(
        () => GuessGameNotifier()..game = game,
        from: guessGameNotifierProvider,
        name: r'guessGameNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$guessGameNotifierHash,
        dependencies: GuessGameNotifierFamily._dependencies,
        allTransitiveDependencies:
            GuessGameNotifierFamily._allTransitiveDependencies,
        game: game,
      );

  GuessGameNotifierProvider._internal(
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
  GuessEntity runNotifierBuild(covariant GuessGameNotifier notifier) {
    return notifier.build(game);
  }

  @override
  Override overrideWith(GuessGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: GuessGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<GuessGameNotifier, GuessEntity>
  createElement() {
    return _GuessGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GuessGameNotifierProvider && other.game == game;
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
mixin GuessGameNotifierRef on AutoDisposeNotifierProviderRef<GuessEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;
}

class _GuessGameNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<GuessGameNotifier, GuessEntity>
    with GuessGameNotifierRef {
  _GuessGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as GuessGameNotifierProvider).game;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
