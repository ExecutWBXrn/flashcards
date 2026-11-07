// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recall_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recallGameNotifierHash() =>
    r'816ac4e1f3716e711d3c405f5a9cd61031a43f28';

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

  RecallGameEntity build(GameEntity game);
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
  RecallGameNotifierProvider call(GameEntity game) {
    return RecallGameNotifierProvider(game);
  }

  @override
  RecallGameNotifierProvider getProviderOverride(
    covariant RecallGameNotifierProvider provider,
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
  RecallGameNotifierProvider(GameEntity game)
    : this._internal(
        () => RecallGameNotifier()..game = game,
        from: recallGameNotifierProvider,
        name: r'recallGameNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recallGameNotifierHash,
        dependencies: RecallGameNotifierFamily._dependencies,
        allTransitiveDependencies:
            RecallGameNotifierFamily._allTransitiveDependencies,
        game: game,
      );

  RecallGameNotifierProvider._internal(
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
  RecallGameEntity runNotifierBuild(covariant RecallGameNotifier notifier) {
    return notifier.build(game);
  }

  @override
  Override overrideWith(RecallGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: RecallGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<RecallGameNotifier, RecallGameEntity>
  createElement() {
    return _RecallGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecallGameNotifierProvider && other.game == game;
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
mixin RecallGameNotifierRef
    on AutoDisposeNotifierProviderRef<RecallGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;
}

class _RecallGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<RecallGameNotifier, RecallGameEntity>
    with RecallGameNotifierRef {
  _RecallGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as RecallGameNotifierProvider).game;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
