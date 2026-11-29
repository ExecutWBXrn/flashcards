import 'package:flashcards/features/auth/presentation/screens/screens.dart';
import 'package:flashcards/features/game/domain/entities/game_entity.dart';
import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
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
        path: '/game/initial',
        builder: (context, state) {
          final extra = state.extra as List<dynamic>?;

          if (extra == null) return const HomeScreen();

          final deck = extra.isNotEmpty ? extra[0] as DeckEntity? : null;
          final game = extra.length > 1 ? extra[1] as GameEntity? : null;
          final gameMode = extra.length > 2 ? extra[2] as GameModeEnum : null;

          if (deck == null) return const HomeScreen();

          return InitialGameScreen(
            deck: deck,
            gameEntity: game,
            gameMode: gameMode ?? GameModeEnum.learning,
          );
        },
      ),
      GoRoute(
        path: '/game/connect',
        builder: (context, state) {
          final extra = state.extra as List<dynamic>?;

          if (extra == null) return const HomeScreen();

          final deck = extra.isNotEmpty ? extra[0] as DeckEntity? : null;
          final game = extra.length > 1 ? extra[1] as GameEntity? : null;
          final gameMode = extra.length > 2 ? extra[2] as GameModeEnum : null;

          if (deck == null) return const HomeScreen();

          return ConnectGameScreen(
            deck: deck,
            gameEntity: game,
            gameMode: gameMode ?? GameModeEnum.learning,
          );
        },
      ),
      GoRoute(
        path: '/game/guess',
        builder: (context, state) {
          final extra = state.extra as List<dynamic>?;

          if (extra == null) return const HomeScreen();

          final deck = extra.isNotEmpty ? extra[0] as DeckEntity? : null;
          final game = extra.length > 1 ? extra[1] as GameEntity? : null;
          final gameMode = extra.length > 2 ? extra[2] as GameModeEnum : null;

          if (deck == null) return const HomeScreen();

          return GuessGameScreen(
            deck: deck,
            gameEntity: game,
            gameMode: gameMode ?? GameModeEnum.learning,
          );
        },
      ),
      GoRoute(
        path: '/game/recall',
        builder: (context, state) {
          final extra = state.extra as List<dynamic>?;

          if (extra == null) return const HomeScreen();

          final deck = extra.isNotEmpty ? extra[0] as DeckEntity? : null;
          final game = extra.length > 1 ? extra[1] as GameEntity? : null;
          final gameMode = extra.length > 2 ? extra[2] as GameModeEnum : null;

          if (deck == null) return const HomeScreen();

          return RecallItGameScreen(
            deck: deck,
            gameEntity: game,
            gameMode: gameMode ?? GameModeEnum.learning,
          );
        },
      ),
      GoRoute(
        path: '/game/write',
        builder: (context, state) {
          final extra = state.extra as List<dynamic>?;

          if (extra == null) return const HomeScreen();

          final deck = extra.isNotEmpty ? extra[0] as DeckEntity? : null;
          final game = extra.length > 1 ? extra[1] as GameEntity? : null;
          final gameMode = extra.length > 2 ? extra[2] as GameModeEnum : null;

          if (deck == null) return const HomeScreen();

          return WriteGameScreen(
            deck: deck,
            gameEntity: game,
            gameMode: gameMode ?? GameModeEnum.learning,
          );
        },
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
