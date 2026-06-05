import 'package:exam_simulator/src/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static void goToRoot(BuildContext context) {
    context.goNamed(RouteNames.root);
  }

  static void goToHome(BuildContext context) {
    context.pushNamed(RouteNames.home);
  }
}
