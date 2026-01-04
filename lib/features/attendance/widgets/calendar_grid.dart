import 'package:flutter/material.dart';
import '../models/attendance_day.dart';
import 'calendar_day_cell.dart';

class CalendarGrid extends StatelessWidget {
  final List<AttendanceDay> days;

  const CalendarGrid({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: days.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemBuilder: (_, i) => CalendarDayCell(day: days[i]),
    );
  }
}
