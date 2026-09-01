import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_providers.g.dart';

/// [FirebaseAuth] instance provider.
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

/// [FirebaseFirestore] instance provider.
@Riverpod(keepAlive: true)
FirebaseFirestore firestore(Ref ref) => FirebaseFirestore.instance;

/// [GoogleSignIn] instance provider.
@Riverpod(keepAlive: true)
GoogleSignIn googleSignIn(Ref ref) => throw UnimplementedError();

/// Gives [Listenable] for go router.
@Riverpod(keepAlive: true)
Listenable authListenable(Ref ref) {

  final notifier = ValueNotifier<int>(0);

  ref..listen(authNotifierProvider, (_, __) {
    notifier.value++;
  })..onDispose(notifier.dispose);

  return notifier;
}
