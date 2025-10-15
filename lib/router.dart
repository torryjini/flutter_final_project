import 'package:flutter_final_project/auth/features/log_in_screen.dart';
import 'package:flutter_final_project/auth/features/sign_up_screen.dart';
import 'package:flutter_final_project/auth/repos/auth_repo.dart';
import 'package:flutter_final_project/main_screen/features/main_navigation_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider((ref) {
  ref.watch(authState);
  return GoRouter(
    initialLocation: "/home",
    redirect: (context, state) {
      final isLoggedIn = ref.watch(authRepo).isLoggedIn;

      if (!isLoggedIn) {
        if (state.subloc != SignUpScreen.routeUrl &&
            state.subloc != LogInScreen.routeUrl) {
          return SignUpScreen.routeUrl;
        }
      } else {
        return MainNavigationScreen.routeUrl;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: MainNavigationScreen.routeUrl,
        builder: (context, state) => const MainNavigationScreen(),
      ),
      GoRoute(
        path: LogInScreen.routeUrl,
        builder: (context, state) => const LogInScreen(),
      ),
      GoRoute(
        path: SignUpScreen.routeUrl,
        builder: (context, state) => const SignUpScreen(),
      ),
    ],
  );
});
