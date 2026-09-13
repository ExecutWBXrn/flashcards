// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$deckNotifierHash() => r'038c46106735d4894545f82d7e9892d23898ac6e';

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

abstract class _$DeckNotifier
    extends BuildlessAutoDisposeStreamNotifier<List<DeckEntity>> {
  late final String? parentId;

  Stream<List<DeckEntity>> build(String? parentId);
}

/// Notifier of deck.
///
/// Copied from [DeckNotifier].
@ProviderFor(DeckNotifier)
const deckNotifierProvider = DeckNotifierFamily();

/// Notifier of deck.
///
/// Copied from [DeckNotifier].
class DeckNotifierFamily extends Family<AsyncValue<List<DeckEntity>>> {
  /// Notifier of deck.
  ///
  /// Copied from [DeckNotifier].
  const DeckNotifierFamily();

  /// Notifier of deck.
  ///
  /// Copied from [DeckNotifier].
  DeckNotifierProvider call(String? parentId) {
    return DeckNotifierProvider(parentId);
  }

  @override
  DeckNotifierProvider getProviderOverride(
    covariant DeckNotifierProvider provider,
  ) {
    return call(provider.parentId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'deckNotifierProvider';
}

/// Notifier of deck.
///
/// Copied from [DeckNotifier].
class DeckNotifierProvider
    extends
        AutoDisposeStreamNotifierProviderImpl<DeckNotifier, List<DeckEntity>> {
  /// Notifier of deck.
  ///
  /// Copied from [DeckNotifier].
  DeckNotifierProvider(String? parentId)
    : this._internal(
        () => DeckNotifier()..parentId = parentId,
        from: deckNotifierProvider,
        name: r'deckNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$deckNotifierHash,
        dependencies: DeckNotifierFamily._dependencies,
        allTransitiveDependencies:
            DeckNotifierFamily._allTransitiveDependencies,
        parentId: parentId,
      );

  DeckNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.parentId,
  }) : super.internal();

  final String? parentId;

  @override
  Stream<List<DeckEntity>> runNotifierBuild(covariant DeckNotifier notifier) {
    return notifier.build(parentId);
  }

  @override
  Override overrideWith(DeckNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: DeckNotifierProvider._internal(
        () => create()..parentId = parentId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        parentId: parentId,
      ),
    );
  }

  @override
  AutoDisposeStreamNotifierProviderElement<DeckNotifier, List<DeckEntity>>
  createElement() {
    return _DeckNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeckNotifierProvider && other.parentId == parentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, parentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DeckNotifierRef
    on AutoDisposeStreamNotifierProviderRef<List<DeckEntity>> {
  /// The parameter `parentId` of this provider.
  String? get parentId;
}

class _DeckNotifierProviderElement
    extends
        AutoDisposeStreamNotifierProviderElement<DeckNotifier, List<DeckEntity>>
    with DeckNotifierRef {
  _DeckNotifierProviderElement(super.provider);

  @override
  String? get parentId => (origin as DeckNotifierProvider).parentId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
