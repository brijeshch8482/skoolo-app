import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/home/presentation/screens/home_screen.dart';
import '../features/homework/controllers/homework_date_controller.dart';
import '../features/homework/screens/homework_screen.dart';
import '../features/attendance/controllers/attendance_controller.dart';
import '../features/attendance/screens/attendance_screen.dart';
import '../features/timetable/controllers/timetable_controller.dart';
import '../features/timetable/screens/timetable_screen.dart';
import '../features/exams/controllers/exams_controller.dart';
import '../features/exams/screens/exams_screen.dart';
import '../features/results/controllers/results_controller.dart';
import '../features/results/screens/results_screen.dart';
import 'route_names.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    RouteNames.home: (_) => const HomeScreen(),

    RouteNames.homework: (_) => ChangeNotifierProvider(
      create: (_) => HomeworkDateController(),
      child: const HomeworkScreen(),
    ),

    RouteNames.attendance: (_) => ChangeNotifierProvider(
      create: (_) => AttendanceController(),
      child: const AttendanceScreen(),
    ),

    RouteNames.timetable: (_) => ChangeNotifierProvider(
      create: (_) => TimetableController(),
      child: const TimetableScreen(),
    ),

    RouteNames.exams: (_) => ChangeNotifierProvider(
      create: (_) => ExamsController(),
      child: const ExamsScreen(),
    ),

    RouteNames.results: (_) => ChangeNotifierProvider(
      create: (_) => ResultsController(),
      child: const ResultsScreen(),
    ),
  };
}
