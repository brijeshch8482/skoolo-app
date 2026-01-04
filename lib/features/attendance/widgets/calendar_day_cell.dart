import 'package:flutter/material.dart';
import '../models/attendance_day.dart';

class CalendarDayCell extends StatelessWidget {
  final AttendanceDay day;

  const CalendarDayCell({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    Color? bg;
    Color text = day.isCurrentMonth ? Colors.black : Colors.grey;

    switch (day.status) {
      case AttendanceStatus.present:
        bg = Colors.green;
        text = Colors.white;
        break;
      case AttendanceStatus.absent:
        bg = Colors.red;
        text = Colors.white;
        break;
      case AttendanceStatus.leave:
        bg = Colors.orange;
        text = Colors.white;
        break;
      case AttendanceStatus.today:
        bg = Colors.blue;
        text = Colors.white;
        break;
      default:
        bg = null;
    }

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 4), // 🔥 fine control
        child: CircleAvatar(
          radius: 16,
          backgroundColor: bg,
          child: Text(
            '${day.date.day}',
            style: TextStyle(color: text),
          ),
        ),
      ),
    );
  }
}
