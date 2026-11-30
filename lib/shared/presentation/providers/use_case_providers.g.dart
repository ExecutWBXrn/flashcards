// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'use_case_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [SilentSignInWithGoogleUseCase] provider.

@ProviderFor(silentSignInWithGoogleUseCase)
final silentSignInWithGoogleUseCaseProvider =
    SilentSignInWithGoogleUseCaseProvider._();

/// [SilentSignInWithGoogleUseCase] provider.

final class SilentSignInWithGoogleUseCaseProvider
    extends
        $FunctionalProvider<
          SilentSignInWithGoogleUseCase,
          SilentSignInWithGoogleUseCase,
          SilentSignInWithGoogleUseCase
        >
    with $Provider<SilentSignInWithGoogleUseCase> {
  /// [SilentSignInWithGoogleUseCase] provider.
  SilentSignInWithGoogleUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'silentSignInWithGoogleUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$silentSignInWithGoogleUseCaseHash();

  @$internal
  @override
  $ProviderElement<SilentSignInWithGoogleUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SilentSignInWithGoogleUseCase create(Ref ref) {
    return silentSignInWithGoogleUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SilentSignInWithGoogleUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SilentSignInWithGoogleUseCase>(
        value,
      ),
    );
  }
}

String _$silentSignInWithGoogleUseCaseHash() =>
    r'c0e3d348739804cd8d01161a1966c7062fc7b28b';

/// [SignOutUseCase] provider.

@ProviderFor(signOutUseCase)
final signOutUseCaseProvider = SignOutUseCaseProvider._();

/// [SignOutUseCase] provider.

final class SignOutUseCaseProvider
    extends $FunctionalProvider<SignOutUseCase, SignOutUseCase, SignOutUseCase>
    with $Provider<SignOutUseCase> {
  /// [SignOutUseCase] provider.
  SignOutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signOutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signOutUseCaseHash();

  @$internal
  @override
  $ProviderElement<SignOutUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignOutUseCase create(Ref ref) {
    return signOutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignOutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignOutUseCase>(value),
    );
  }
}

String _$signOutUseCaseHash() => r'80a9fcfde9bd8dc17fc5c14d476c8649850513e3';

/// [AuthWithGoogleUseCase] provider.

@ProviderFor(authWithGoogleUseCase)
final authWithGoogleUseCaseProvider = AuthWithGoogleUseCaseProvider._();

/// [AuthWithGoogleUseCase] provider.

final class AuthWithGoogleUseCaseProvider
    extends
        $FunctionalProvider<
          AuthWithGoogleUseCase,
          AuthWithGoogleUseCase,
          AuthWithGoogleUseCase
        >
    with $Provider<AuthWithGoogleUseCase> {
  /// [AuthWithGoogleUseCase] provider.
  AuthWithGoogleUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authWithGoogleUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authWithGoogleUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthWithGoogleUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthWithGoogleUseCase create(Ref ref) {
    return authWithGoogleUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthWithGoogleUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthWithGoogleUseCase>(value),
    );
  }
}

String _$authWithGoogleUseCaseHash() =>
    r'23c9c46178afefcd2ea7d37e8c76e6e45ab51398';
