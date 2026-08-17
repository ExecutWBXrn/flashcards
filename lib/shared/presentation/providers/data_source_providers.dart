import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flashcards/shared/data/datasource/remote/firebase_auth_ds.dart';
import 'package:flashcards/shared/data/datasource/remote/firebase_auth_ds_impl.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'data_source_providers.g.dart';

/// [FirebaseAuthDs] provider.
@Riverpod(keepAlive: true)
FirebaseAuthDs firebaseAuthDs(Ref ref) => FirebaseAuthDsImpl(
  talker: ref.read(talkerProvider),
  firebaseAuth: ref.read(firebaseAuthProvider),
  googleSignIn: ref.read(googleSignInProvider),
);

