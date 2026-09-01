import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flashcards/core/router/router.dart';
import 'package:flashcards/core/theme/theme.dart';
import 'package:flashcards/firebase_options.dart';
import 'package:flashcards/shared/presentation/providers/firebase_providers.dart';
import 'package:flashcards/shared/presentation/providers/service_providers.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final talker = TalkerFlutter.init();

  final googleSignInInst = GoogleSignIn.instance;
  await googleSignInInst.initialize(
    serverClientId:
        '289059547254-jr0q9ehhun2u4hrlkj554cs4ko8sl10m.apps.googleusercontent.com',
  );

  runApp(
    ProviderScope(
      observers: [TalkerRiverpodObserver(talker: talker)],
      overrides: [
        talkerProvider.overrideWithValue(talker),
        googleSignInProvider.overrideWithValue(googleSignInInst),
      ],
      child: const _MyApp(),
    ),
  );
}

class _MyApp extends ConsumerWidget {
  const _MyApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(routerProvider),
      theme: ref.read(themeProvider),
    );
  }
}
