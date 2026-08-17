import 'package:flashcards/shared/domain/repo/auth_repository.dart';

/// Use case of auth with google.
final class AuthWithGoogleUseCase {
  /// Constructor.
  AuthWithGoogleUseCase({required this._repository});

  final AuthRepository _repository;

  /// Call use case
  Future<void> call() async {
    await _repository.authWithGoogle();
  }
}
