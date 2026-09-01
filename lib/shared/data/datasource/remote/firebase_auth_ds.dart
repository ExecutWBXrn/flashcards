
import 'package:firebase_auth/firebase_auth.dart';

/// Abstract firebase authentification data source.
abstract interface class FirebaseAuthDs {
  /// Try sign in silently via google.
  Future<void> trySilentWithGoogle();
  /// Auth via google.
  Future<User?> authWithGoogle();
  /// Sign out.
  Future<void> signOut();
}
