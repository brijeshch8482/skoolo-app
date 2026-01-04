import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/attendance_controller.dart';
import 'calendar_header.dart';
import 'week_days_row.dart';
import 'calendar_grid.dart';

class AttendanceCalendar extends StatelessWidget {
  const AttendanceCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AttendanceController>();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          const CalendarHeader(),
          const Divider(
            height: 0,
            thickness: 0.5,
          ),
          const WeekDaysRow(),
          CalendarGrid(days: controller.calendarDays),
        ],
      ),
    );
  }
}
