import 'package:flashcards/shared/domain/repo/auth_repository.dart';

/// Use case of silent sign in with google.
final class SilentSignInWithGoogleUseCase {
  /// Constructor.
  SilentSignInWithGoogleUseCase({required this._repository});

  final AuthRepository _repository;

  /// Call method.
  Future<void> call() async {
    await _repository.silentSignInWithGoogle();
  }

}
