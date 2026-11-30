// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guess_game_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Guess game notifier.

@ProviderFor(GuessGameNotifier)
final guessGameProvider = GuessGameNotifierFamily._();

/// Guess game notifier.
final class GuessGameNotifierProvider
    extends $NotifierProvider<GuessGameNotifier, GuessEntity> {
  /// Guess game notifier.
  GuessGameNotifierProvider._({
    required GuessGameNotifierFamily super.from,
    required (
      GameEntity, {
      DeckEntity deck,
      GameModeEnum gameMode,
      GameEntity? gameDummy,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'guessGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$guessGameNotifierHash();

  @override
  String toString() {
    return r'guessGameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  GuessGameNotifier create() => GuessGameNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GuessEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GuessEntity>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is GuessGameNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$guessGameNotifierHash() => r'263c4276603a54a4b0dd9e48c739e305b0461dd7';

/// Guess game notifier.

final class GuessGameNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          GuessGameNotifier,
          GuessEntity,
          GuessEntity,
          GuessEntity,
          (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          })
        > {
  GuessGameNotifierFamily._()
    : super(
        retry: null,
        name: r'guessGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Guess game notifier.

  GuessGameNotifierProvider call(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  }) => GuessGameNotifierProvider._(
    argument: (game, deck: deck, gameMode: gameMode, gameDummy: gameDummy),
    from: this,
  );

  @override
  String toString() => r'guessGameProvider';
}

/// Guess game notifier.

abstract class _$GuessGameNotifier extends $Notifier<GuessEntity> {
  late final _$args =
      ref.$arg
          as (
            GameEntity, {
            DeckEntity deck,
            GameModeEnum gameMode,
            GameEntity? gameDummy,
          });
  GameEntity get game => _$args.$1;
  DeckEntity get deck => _$args.deck;
  GameModeEnum get gameMode => _$args.gameMode;
  GameEntity? get gameDummy => _$args.gameDummy;

  GuessEntity build(
    GameEntity game, {
    required DeckEntity deck,
    required GameModeEnum gameMode,
    GameEntity? gameDummy,
  });
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GuessEntity, GuessEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GuessEntity, GuessEntity>,
              GuessEntity,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(
        _$args.$1,
        deck: _$args.deck,
        gameMode: _$args.gameMode,
        gameDummy: _$args.gameDummy,
      ),
    );
  }
}
