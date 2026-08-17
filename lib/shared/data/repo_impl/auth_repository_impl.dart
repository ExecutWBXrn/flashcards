import 'package:flashcards/shared/data/datasource/remote/firebase_auth_ds.dart';
import 'package:flashcards/shared/domain/repo/auth_repository.dart';

/// Implementation of [AuthRepository].
final class AuthRepositoryImpl implements AuthRepository {
  /// Constructor.
  AuthRepositoryImpl({required this._firebaseAuthDs});

  final FirebaseAuthDs _firebaseAuthDs;

  @override
  Future<void> authWithGoogle() async {
    await _firebaseAuthDs.authWithGoogle();
  }

  @override
  Future<void> silentSignInWithGoogle() async {
    await _firebaseAuthDs.trySilentWithGoogle();
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuthDs.signOut();
  }
}
