import 'package:flashcards/freatures/auth/presentation/screens/screens.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/firebase_providers.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

/// Routes of an application
@riverpod
GoRouter router(Ref ref) {

  return GoRouter(
      initialLocation: '/home',
      refreshListenable: ref.watch(authListenableProvider),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
        GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
        GoRoute(path: '/home', builder: (context, state) => const SizedBox()),
      ],
      redirect: (context, state) {
        final userAsync = ref.read(authNotifierProvider);

        if(userAsync.isLoading || userAsync.isRefreshing) {
          return '/';
        }

        final user = userAsync.valueOrNull;
        final isAuthRoute = state.uri.path == '/auth';

        if(user == null && !isAuthRoute){
          return '/auth';
        }

        if(user != null && isAuthRoute) {
          return '/home';
        }

        return null;
      }
  );
}
