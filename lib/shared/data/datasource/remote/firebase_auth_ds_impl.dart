import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/shared/data/datasource/remote/firebase_auth_ds.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Implementation of [FirebaseAuthDs].
final class FirebaseAuthDsImpl implements FirebaseAuthDs {
  /// Constructor.
  FirebaseAuthDsImpl({
    required this._talker,
    required this._firebaseAuth,
    required this._googleSignIn,
  });

  final GoogleSignIn _googleSignIn;
  final FirebaseAuth _firebaseAuth;
  final Talker _talker;

  @override
  Future<void> trySilentWithGoogle() async {
    try {
      _talker.log('try to silent sign in via google');
      final googleUser = await _googleSignIn.attemptLightweightAuthentication();

      if (googleUser == null) {
        _talker.info('fail to silent sign in via google');
        return;
      }

      await _signInToFirebase(googleUser);
    } catch (e, st) {
      _talker.error(
        'Error in shared ds / firebase_auth_ds_impl / trySilentWithGoogle',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<void> authWithGoogle() async {
    try {
      _talker.log('try to authWithGoogle');
      final googleUser = await _googleSignIn.authenticate();
      
      await _signInToFirebase(googleUser);

    } catch (e, st) {
      _talker.error(
        'Error in shared ds / firebase_auth_ds_impl / authWithGoogle',
        e,
        st,
      );
      rethrow;
    }
  }

  Future<void> _signInToFirebase(GoogleSignInAccount googleUser) async {
    try {
      _talker.log('try to _signInToFirebase');
      final userAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: userAuth.idToken,
      );

      await _firebaseAuth.signInWithCredential(credential);

    } catch (e, st) {
      _talker.error(
        'Error in shared ds / firebase_auth_ds_impl / _signInToFirebase',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      _talker.log('try to signOut');

      await _firebaseAuth.signOut();

    } catch (e, st) {
      _talker.error(
        'Error in shared ds / firebase_auth_ds_impl / signOut',
        e,
        st,
      );
      rethrow;
    }
  }
}
