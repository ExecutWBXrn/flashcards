import 'package:flashcards/freatures/auth/presentation/screens/screens.dart';
import 'package:flashcards/freatures/home/presentation/screens/screens.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/firebase_providers.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart';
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
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/folder/:id', builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final deck = state.extra as DeckEntity?;

          if(deck == null) return const HomeScreen();

          return FolderScreen(id: id, deckEntity: deck,);
        }),
      ],
      redirect: (context, state) {
        final userAsync = ref.read(authNotifierProvider);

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
