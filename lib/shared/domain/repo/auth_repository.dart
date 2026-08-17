
/// Authentification repository.
abstract interface class AuthRepository {
  /// Authentification via google account.
  Future<void> authWithGoogle();
  /// Silent authentification via google account.
  Future<void> silentSignInWithGoogle();
  /// Sign out.
  Future<void> signOut();
}
