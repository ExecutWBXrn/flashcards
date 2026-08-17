
/// Abstract firebase authentification data source.
abstract interface class FirebaseAuthDs {
  /// Try sign in silently via google.
  Future<void> trySilentWithGoogle();
  /// Auth via google.
  Future<void> authWithGoogle();
  /// Sign out.
  Future<void> signOut();
}
