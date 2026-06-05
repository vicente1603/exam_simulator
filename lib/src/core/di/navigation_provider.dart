import 'package:exam_simulator/src/core/notifiers/navigation_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigationNotifierProvider = NotifierProvider<NavigationNotifier, int>(
  NavigationNotifier.new,
);
