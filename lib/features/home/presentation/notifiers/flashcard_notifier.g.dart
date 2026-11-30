// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flashcard_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Flash card notifier.

@ProviderFor(FlashcardNotifier)
final flashcardProvider = FlashcardNotifierFamily._();

/// Flash card notifier.
final class FlashcardNotifierProvider
    extends $StreamNotifierProvider<FlashcardNotifier, List<CardEntity>> {
  /// Flash card notifier.
  FlashcardNotifierProvider._({
    required FlashcardNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'flashcardProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$flashcardNotifierHash();

  @override
  String toString() {
    return r'flashcardProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FlashcardNotifier create() => FlashcardNotifier();

  @override
  bool operator ==(Object other) {
    return other is FlashcardNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$flashcardNotifierHash() => r'33e43be39f095216ec2d7330a9a3166fd731db09';

/// Flash card notifier.

final class FlashcardNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          FlashcardNotifier,
          AsyncValue<List<CardEntity>>,
          List<CardEntity>,
          Stream<List<CardEntity>>,
          String
        > {
  FlashcardNotifierFamily._()
    : super(
        retry: null,
        name: r'flashcardProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Flash card notifier.

  FlashcardNotifierProvider call(String deckId) =>
      FlashcardNotifierProvider._(argument: deckId, from: this);

  @override
  String toString() => r'flashcardProvider';
}

/// Flash card notifier.

abstract class _$FlashcardNotifier extends $StreamNotifier<List<CardEntity>> {
  late final _$args = ref.$arg as String;
  String get deckId => _$args;

  Stream<List<CardEntity>> build(String deckId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<CardEntity>>, List<CardEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<CardEntity>>, List<CardEntity>>,
              AsyncValue<List<CardEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
