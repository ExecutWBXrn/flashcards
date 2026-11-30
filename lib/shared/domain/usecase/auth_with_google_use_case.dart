import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/core/error/failures.dart';
import 'package:flashcards/shared/domain/repo/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

/// Use case of auth with google.
final class AuthWithGoogleUseCase {
  /// Constructor.
  AuthWithGoogleUseCase({required this._repository});

  final AuthRepository _repository;

  /// Call use case
  Future<Either<Failure, User?>> call() async {
    return await _repository.authWithGoogle();
  }
}
