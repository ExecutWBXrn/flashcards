import 'package:flashcards/shared/domain/usecase/auth_with_google_use_case.dart';
import 'package:flashcards/shared/domain/usecase/sign_out_use_case.dart';
import 'package:flashcards/shared/domain/usecase/silent_sign_in_with_google_use_case.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'use_case_providers.g.dart';

/// [SilentSignInWithGoogleUseCase] provider.
@riverpod
SilentSignInWithGoogleUseCase silentSignInWithGoogleUseCase(Ref ref) =>
    SilentSignInWithGoogleUseCase(repository: ref.read(authRepositoryProvider));

/// [SignOutUseCase] provider.
@riverpod
SignOutUseCase signOutUseCase(Ref ref) =>
    SignOutUseCase(repository: ref.read(authRepositoryProvider));


/// [AuthWithGoogleUseCase] provider.
@riverpod
AuthWithGoogleUseCase authWithGoogleUseCase(Ref ref) =>
    AuthWithGoogleUseCase(repository: ref.read(authRepositoryProvider));
