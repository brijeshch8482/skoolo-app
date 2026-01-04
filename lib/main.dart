import 'package:flutter/material.dart';
import 'package:skoolo_app/routes/app_router.dart';
import 'package:skoolo_app/routes/app_routes.dart';
import 'package:skoolo_app/routes/route_names.dart';

void main() {
  runApp(const SkooloApp());
}

class SkooloApp extends StatelessWidget {
  const SkooloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skoolo',
      debugShowCheckedModeBanner: false,
      navigatorKey: AppRouter.navigatorKey,
      initialRoute: RouteNames.home,
      routes: AppRoutes.routes,
    );
  }
}
