// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_source_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [FirebaseAuthDs] provider.

@ProviderFor(firebaseAuthDs)
final firebaseAuthDsProvider = FirebaseAuthDsProvider._();

/// [FirebaseAuthDs] provider.

final class FirebaseAuthDsProvider
    extends $FunctionalProvider<FirebaseAuthDs, FirebaseAuthDs, FirebaseAuthDs>
    with $Provider<FirebaseAuthDs> {
  /// [FirebaseAuthDs] provider.
  FirebaseAuthDsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseAuthDsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseAuthDsHash();

  @$internal
  @override
  $ProviderElement<FirebaseAuthDs> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseAuthDs create(Ref ref) {
    return firebaseAuthDs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseAuthDs value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseAuthDs>(value),
    );
  }
}

String _$firebaseAuthDsHash() => r'4092de4d369e9478cdcea8ca2e0543e8046dd240';
