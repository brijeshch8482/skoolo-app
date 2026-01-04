import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/attendance_controller.dart';

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<AttendanceController>();
    final m = c.currentMonth;

    return Padding(
      padding: const EdgeInsets.all(0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: c.previousMonth,
          ),
          const Spacer(),
          Text(
            "${_months[m.month - 1]} ${m.year}",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: c.nextMonth,
          ),
        ],
      ),
    );
  }
}

const _months = [
  'January','February','March','April','May','June',
  'July','August','September','October','November','December'
];
