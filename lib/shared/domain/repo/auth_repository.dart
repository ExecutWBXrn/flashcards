
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:fpdart/fpdart.dart';

/// Authentification repository.
abstract interface class AuthRepository {
  /// Authentification via google account.
  Future<Either<Failure, User?>> authWithGoogle();
  /// Silent authentification via google account.
  Future<void> silentSignInWithGoogle();
  /// Sign out.
  Future<void> signOut();
}
