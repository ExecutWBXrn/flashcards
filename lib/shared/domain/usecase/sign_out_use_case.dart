import 'package:flashcards/shared/domain/repo/auth_repository.dart';

/// Use case of sign out method.
final class SignOutUseCase {

  /// Constructor of [SignOutUseCase].
  SignOutUseCase({required this._repository,});

  final AuthRepository _repository;

  /// Call method of [SignOutUseCase].
  Future<void> call() async {
    await _repository.signOut();
  }

}
