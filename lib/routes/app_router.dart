import 'package:flutter/material.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static Future<T?> push<T>(String route, {Object? args}) {
    return navigatorKey.currentState!
        .pushNamed<T>(route, arguments: args);
  }

  static void pop<T>([T? result]) {
    navigatorKey.currentState!.pop(result);
  }
}
