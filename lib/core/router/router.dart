import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

/// Routes of an application
@riverpod
GoRouter router(Ref ref) {

  return GoRouter(
      initialLocation: '/home',
      routes: [
      ],
      redirect: (context, state) {
        const user = 1;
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
