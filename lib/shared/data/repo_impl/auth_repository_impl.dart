import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/data/datasource/remote/firebase_auth_ds.dart';
import 'package:flashcards/shared/domain/repo/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

/// Implementation of [AuthRepository].
final class AuthRepositoryImpl implements AuthRepository {
  /// Constructor.
  AuthRepositoryImpl({required this._firebaseAuthDs});

  final FirebaseAuthDs _firebaseAuthDs;

  @override
  Future<Either<Failure, User?>> authWithGoogle() async {
    return await TaskEither<Failure, User?>.tryCatch(() async {
      return await _firebaseAuthDs.authWithGoogle();
    }, (error, stackTrace) {
      return const NetworkFailure('No internet connection');
    }).run();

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
