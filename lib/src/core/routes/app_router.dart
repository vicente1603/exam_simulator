import 'package:exam_simulator/src/core/routes/route_names.dart';
import 'package:exam_simulator/src/core/routes/route_paths.dart';
import 'package:exam_simulator/src/features/home_screen.dart';
import 'package:exam_simulator/src/features/not_found/not_found_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final router = GoRouter(
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      GoRoute(
        path: RoutePaths.root,
        redirect: (context, state) => RoutePaths.home,
      ),
      GoRoute(
        name: RouteNames.home,
        path: RoutePaths.home,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
