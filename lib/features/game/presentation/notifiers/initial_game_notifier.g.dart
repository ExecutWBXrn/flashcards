// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initial_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Initial game notifier.

@ProviderFor(InitialGameNotifier)
final initialGameProvider = InitialGameNotifierFamily._();

/// Initial game notifier.
final class InitialGameNotifierProvider
    extends $NotifierProvider<InitialGameNotifier, InitialGameEntity> {
  /// Initial game notifier.
  InitialGameNotifierProvider._({
    required InitialGameNotifierFamily super.from,
    required GameEntity super.argument,
  }) : super(
         retry: null,
         name: r'initialGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$initialGameNotifierHash();

  @override
  String toString() {
    return r'initialGameProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InitialGameNotifier create() => InitialGameNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InitialGameEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InitialGameEntity>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InitialGameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$initialGameNotifierHash() =>
    r'2283758a14a9d4afca8d628d955399c15699096c';

/// Initial game notifier.

final class InitialGameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          InitialGameNotifier,
          InitialGameEntity,
          InitialGameEntity,
          InitialGameEntity,
          GameEntity
        > {
  InitialGameNotifierFamily._()
    : super(
        retry: null,
        name: r'initialGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Initial game notifier.

  InitialGameNotifierProvider call(GameEntity game) =>
      InitialGameNotifierProvider._(argument: game, from: this);

  @override
  String toString() => r'initialGameProvider';
}

/// Initial game notifier.

abstract class _$InitialGameNotifier extends $Notifier<InitialGameEntity> {
  late final _$args = ref.$arg as GameEntity;
  GameEntity get game => _$args;

  InitialGameEntity build(GameEntity game);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InitialGameEntity, InitialGameEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InitialGameEntity, InitialGameEntity>,
              InitialGameEntity,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
