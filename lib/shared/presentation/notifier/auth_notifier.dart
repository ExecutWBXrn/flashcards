import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_notifier.g.dart';

/// Auth notifier.
@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {

  @override
  Stream<User?> build() {
    final firebaseAuth = ref.watch(firebaseAuthProvider);

    if(firebaseAuth.currentUser == null) {
      silentSignIn();
    }

    return firebaseAuth.authStateChanges();
  }

  /// Sign in with google.
  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();

    final result = await ref.read(authWithGoogleUseCaseProvider)();

    result.fold((failure) {
      state = AsyncError(failure.message, StackTrace.current);
    }, (user) {
      state = AsyncData<User?>(user);
    });
  }

  /// Loading.
  Future<void> loading() async {
    state = const AsyncLoading();
  }

  /// Silent sign in with google.
  Future<void> silentSignIn() async {
    await ref.read(silentSignInWithGoogleUseCaseProvider)();
  }

  /// Sign out method.
  Future<void> signOut() async {
    await ref.read(signOutUseCaseProvider)();
  }

}
