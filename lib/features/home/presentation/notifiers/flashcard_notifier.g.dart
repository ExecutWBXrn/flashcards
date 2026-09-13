// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flashcard_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$flashcardNotifierHash() => r'5853ae02f85007b37d48c733f862eedc55b53e5a';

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

abstract class _$FlashcardNotifier
    extends BuildlessAutoDisposeStreamNotifier<List<CardEntity>> {
  late final String deckId;

  Stream<List<CardEntity>> build(String deckId);
}

/// Flash card notifier.
///
/// Copied from [FlashcardNotifier].
@ProviderFor(FlashcardNotifier)
const flashcardNotifierProvider = FlashcardNotifierFamily();

/// Flash card notifier.
///
/// Copied from [FlashcardNotifier].
class FlashcardNotifierFamily extends Family<AsyncValue<List<CardEntity>>> {
  /// Flash card notifier.
  ///
  /// Copied from [FlashcardNotifier].
  const FlashcardNotifierFamily();

  /// Flash card notifier.
  ///
  /// Copied from [FlashcardNotifier].
  FlashcardNotifierProvider call(String deckId) {
    return FlashcardNotifierProvider(deckId);
  }

  @override
  FlashcardNotifierProvider getProviderOverride(
    covariant FlashcardNotifierProvider provider,
  ) {
    return call(provider.deckId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'flashcardNotifierProvider';
}

/// Flash card notifier.
///
/// Copied from [FlashcardNotifier].
class FlashcardNotifierProvider
    extends
        AutoDisposeStreamNotifierProviderImpl<
          FlashcardNotifier,
          List<CardEntity>
        > {
  /// Flash card notifier.
  ///
  /// Copied from [FlashcardNotifier].
  FlashcardNotifierProvider(String deckId)
    : this._internal(
        () => FlashcardNotifier()..deckId = deckId,
        from: flashcardNotifierProvider,
        name: r'flashcardNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$flashcardNotifierHash,
        dependencies: FlashcardNotifierFamily._dependencies,
        allTransitiveDependencies:
            FlashcardNotifierFamily._allTransitiveDependencies,
        deckId: deckId,
      );

  FlashcardNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.deckId,
  }) : super.internal();

  final String deckId;

  @override
  Stream<List<CardEntity>> runNotifierBuild(
    covariant FlashcardNotifier notifier,
  ) {
    return notifier.build(deckId);
  }

  @override
  Override overrideWith(FlashcardNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: FlashcardNotifierProvider._internal(
        () => create()..deckId = deckId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        deckId: deckId,
      ),
    );
  }

  @override
  AutoDisposeStreamNotifierProviderElement<FlashcardNotifier, List<CardEntity>>
  createElement() {
    return _FlashcardNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FlashcardNotifierProvider && other.deckId == deckId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, deckId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FlashcardNotifierRef
    on AutoDisposeStreamNotifierProviderRef<List<CardEntity>> {
  /// The parameter `deckId` of this provider.
  String get deckId;
}

class _FlashcardNotifierProviderElement
    extends
        AutoDisposeStreamNotifierProviderElement<
          FlashcardNotifier,
          List<CardEntity>
        >
    with FlashcardNotifierRef {
  _FlashcardNotifierProviderElement(super.provider);

  @override
  String get deckId => (origin as FlashcardNotifierProvider).deckId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
