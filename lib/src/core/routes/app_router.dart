import 'package:exam_simulator/src/core/root_navigation.dart';
import 'package:exam_simulator/src/core/routes/route_names.dart';
import 'package:exam_simulator/src/core/routes/route_paths.dart';
import 'package:exam_simulator/src/features/auth/presentation/screens/forgot_password/forgot_password_screen.dart';
import 'package:exam_simulator/src/features/auth/presentation/screens/login/login_screen.dart';
import 'package:exam_simulator/src/features/auth/presentation/screens/register/register_screen.dart';
import 'package:exam_simulator/src/features/not_found/not_found_screen.dart';
import 'package:exam_simulator/src/features/splash/presentation/screens/splash/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: RoutePaths.splash,
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: <GoRoute>[
      GoRoute(
        name: RouteNames.root,
        path: RoutePaths.root,
        builder: (context, state) => const RootNavigation(),
        routes: <GoRoute>[
          GoRoute(
            name: RouteNames.forgotPassword,
            path: RoutePaths.forgotPassword,
            builder: (context, state) => const ForgotPasswordScreen(),
          ),
          GoRoute(
            name: RouteNames.login,
            path: RoutePaths.login,
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            name: RouteNames.register,
            path: RoutePaths.register,
            builder: (context, state) => const RegisterScreen(),
          ),
          GoRoute(
            name: RouteNames.splash,
            path: RoutePaths.splash,
            builder: (context, state) => const SplashScreen(),
          ),
        ],
      ),
    ],
  );
}
