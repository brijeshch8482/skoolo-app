import 'package:flutter/material.dart';
import '../data/attendance_dummy_api.dart';
import '../models/attendance_day.dart';
import '../models/attendance_summary.dart';
import '../utils/calendar_utils.dart';

class AttendanceController extends ChangeNotifier {
  /// 🔹 Current selected month
  DateTime currentMonth = DateTime.now();

  /// 🔹 API-driven summary
  AttendanceSummary? summary;

  /// 🔹 Calendar days (full grid incl. prev/next month)
  List<AttendanceDay> calendarDays = [];

  /// 🔹 UI states
  bool isLoading = false;
  String? error;

  AttendanceController() {
    loadMonth(currentMonth);
  }

  /// 🔁 Load attendance for a month (API now, real API later)
  Future<void> loadMonth(DateTime month) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final monthStr =
          "${month.year}-${month.month.toString().padLeft(2, '0')}";

      /// 🔹 API call (dummy now)
      final response = await fetchAttendance(monthStr);

      /// 🔹 SUMMARY FROM API
      summary = AttendanceSummary.fromJson(response['summary']);

      /// 🔹 Attendance map from API
      final Map<DateTime, AttendanceStatus> apiMap = {};

      for (final item in response['attendance']) {
        apiMap[DateTime.parse(item['date'])] =
            AttendanceStatus.values.byName(item['status']);
      }

      /// 🔹 Generate full calendar grid
      calendarDays = generateCalendarDays(
        month: month,
        apiDays: apiMap,
      );

      currentMonth = month;
    } catch (e) {
      error = 'Failed to load attendance';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// ➡️ Next month
  void nextMonth() {
    final next = DateTime(currentMonth.year, currentMonth.month + 1);
    loadMonth(next);
  }

  /// ⬅️ Previous month
  void previousMonth() {
    final prev = DateTime(currentMonth.year, currentMonth.month - 1);
    loadMonth(prev);
  }
}
