import '../models/attendance_day.dart';

List<AttendanceDay> generateCalendarDays({
  required DateTime month,
  required Map<DateTime, AttendanceStatus> apiDays,
}) {
  final first = DateTime(month.year, month.month, 1);
  final last = DateTime(month.year, month.month + 1, 0);

  final start = first.subtract(Duration(days: first.weekday % 7));
  final end = last.add(Duration(days: 6 - last.weekday % 7));

  final today = DateTime.now();

  List<AttendanceDay> days = [];

  for (DateTime d = start; !d.isAfter(end); d = d.add(const Duration(days: 1))) {
    AttendanceStatus status = apiDays[d] ?? AttendanceStatus.none;

    if (_sameDate(d, today)) {
      status = AttendanceStatus.today;
    }

    days.add(
      AttendanceDay(
        date: d,
        status: status,
        isCurrentMonth: d.month == month.month,
      ),
    );
  }

  return days;
}

bool _sameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
