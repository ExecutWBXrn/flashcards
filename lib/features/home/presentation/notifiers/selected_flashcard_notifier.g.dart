// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_flashcard_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [SelectedFlashcardNotifier] provider.

@ProviderFor(SelectedFlashcardNotifier)
final selectedFlashcardProvider = SelectedFlashcardNotifierProvider._();

/// [SelectedFlashcardNotifier] provider.
final class SelectedFlashcardNotifierProvider
    extends $NotifierProvider<SelectedFlashcardNotifier, Set<CardEntity>> {
  /// [SelectedFlashcardNotifier] provider.
  SelectedFlashcardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedFlashcardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedFlashcardNotifierHash();

  @$internal
  @override
  SelectedFlashcardNotifier create() => SelectedFlashcardNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<CardEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<CardEntity>>(value),
    );
  }
}

String _$selectedFlashcardNotifierHash() =>
    r'515cce88f40d9f005256364bc80ab921c3430e0a';

/// [SelectedFlashcardNotifier] provider.

abstract class _$SelectedFlashcardNotifier extends $Notifier<Set<CardEntity>> {
  Set<CardEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<CardEntity>, Set<CardEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<CardEntity>, Set<CardEntity>>,
              Set<CardEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
