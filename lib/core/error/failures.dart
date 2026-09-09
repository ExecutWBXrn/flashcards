/// Failed sealed class.
sealed class Failure implements Exception {
  /// Construction of an [Failure]
  const Failure(this.message);

  /// Describes failure.
  final String message;
}

/// Network failure.
final class NetworkFailure extends Failure {
  /// Constructor.
  const NetworkFailure([super.message = 'Connect to internet']);
}

/// User not logged in failure.
final class AuthNotSignedInFailure extends Failure {
  /// Constructor.
  const AuthNotSignedInFailure([super.message = 'User not logged']);
}

/// Create failure.
final class CreateFailure extends Failure {
  /// Constructor.
  const CreateFailure([super.message = 'Fail to create']);
}

/// Fetch failure.
final class FetchFailure extends Failure {
  /// Constructor.
  const FetchFailure([super.message = 'Fail to fetch']);
}

/// Update failure.
final class UpdateFailure extends Failure {
  /// Constructor.
  const UpdateFailure([super.message = 'Fail to update']);
}

/// Delete failure.
final class DeleteFailure extends Failure {
  /// Constructor.
  const DeleteFailure([super.message = 'Fail to delete']);
}

/// Move failure.
final class MoveFailure extends Failure {
  /// Constructor.
  const MoveFailure([super.message = 'Fail to move']);
}
