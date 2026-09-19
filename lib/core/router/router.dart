import 'package:flashcards/features/auth/presentation/screens/screens.dart';
import 'package:flashcards/features/game/presentation/screens/screens.dart';
import 'package:flashcards/features/home/presentation/screens/screens.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flashcards/shared/presentation/providers/firebase_providers.dart';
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
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/folder/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final deck = state.extra as DeckEntity?;

          if (deck == null) return const HomeScreen();

          return FolderScreen(id: id, deckEntity: deck);
        },
      ),
      GoRoute(
        path: '/game/connect',
        builder: (context, state) => const ConnectGameScreen(),
      ),
      GoRoute(
        path: '/game/guess',
        builder: (context, state) => const GuessGameScreen(),
      ),
      GoRoute(
        path: '/game/recall',
        builder: (context, state) => const RecallItGameScreen(),
      ),
      GoRoute(
        path: '/game/write',
        builder: (context, state) => const WriteGameScreen(),
      ),
    ],
    redirect: (context, state) {
      final userAsync = ref.read(authNotifierProvider);

      final user = userAsync.valueOrNull;
      final isAuthRoute = state.uri.path == '/auth';

      if (user == null && !isAuthRoute) {
        return '/auth';
      }

      if (user != null && isAuthRoute) {
        return '/home';
      }

      return null;
    },
  );
}
