enum AttendanceStatus { present, absent, leave, none, today }

class AttendanceDay {
  final DateTime date;
  final AttendanceStatus status;
  final bool isCurrentMonth;

  AttendanceDay({
    required this.date,
    required this.status,
    required this.isCurrentMonth,
  });
}
