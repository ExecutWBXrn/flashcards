// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'write_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$writeGameNotifierHash() => r'85c19af76ea1df0244afab07462a34e7f2f2963c';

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

  WriteGameEntity build(GameEntity game);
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
  WriteGameNotifierProvider call(GameEntity game) {
    return WriteGameNotifierProvider(game);
  }

  @override
  WriteGameNotifierProvider getProviderOverride(
    covariant WriteGameNotifierProvider provider,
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
  WriteGameNotifierProvider(GameEntity game)
    : this._internal(
        () => WriteGameNotifier()..game = game,
        from: writeGameNotifierProvider,
        name: r'writeGameNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$writeGameNotifierHash,
        dependencies: WriteGameNotifierFamily._dependencies,
        allTransitiveDependencies:
            WriteGameNotifierFamily._allTransitiveDependencies,
        game: game,
      );

  WriteGameNotifierProvider._internal(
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
  WriteGameEntity runNotifierBuild(covariant WriteGameNotifier notifier) {
    return notifier.build(game);
  }

  @override
  Override overrideWith(WriteGameNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: WriteGameNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<WriteGameNotifier, WriteGameEntity>
  createElement() {
    return _WriteGameNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WriteGameNotifierProvider && other.game == game;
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
mixin WriteGameNotifierRef on AutoDisposeNotifierProviderRef<WriteGameEntity> {
  /// The parameter `game` of this provider.
  GameEntity get game;
}

class _WriteGameNotifierProviderElement
    extends
        AutoDisposeNotifierProviderElement<WriteGameNotifier, WriteGameEntity>
    with WriteGameNotifierRef {
  _WriteGameNotifierProviderElement(super.provider);

  @override
  GameEntity get game => (origin as WriteGameNotifierProvider).game;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
