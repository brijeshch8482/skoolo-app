import 'package:flutter/material.dart';
import '../models/attendance_model.dart';

class AttendanceController extends ChangeNotifier {
  bool isLoading = false;
  DateTime selectedMonth = DateTime.now();
  
  // Stores raw daily data (Cache for fetched months)
  // Key: "2024-04" -> Value: List of days
  final Map<String, List<AttendanceDay>> _cache = {};
  
  // Filtered data for selected month
  List<AttendanceDay> monthlyData = [];
  AttendanceStats? stats;

  final List<String> tabs = ["Overview", "History"];

  Future<void> loadAttendance() async {
    // Initial Load (Current Month)
    await changeMonth(DateTime.now());
  }

  Future<void> changeMonth(DateTime newMonth) async {
    isLoading = true;
    selectedMonth = newMonth;
    notifyListeners();

    // Key for Cache (e.g., "2024-5")
    String key = "${newMonth.year}-${newMonth.month}";

    if (_cache.containsKey(key)) {
      // 1. Data cached hai? Wahi se utha lo (No API Call)
      monthlyData = _cache[key]!;
    } else {
      // 2. Data nahi hai? API call karo (Simulated here)
      await Future.delayed(const Duration(milliseconds: 500)); // Network delay
      
      // Mock Data Generation for THAT SPECIFIC MONTH
      List<AttendanceDay> fetchedData = _generateMockDataForMonth(newMonth);
      
      // Cache mein save karo
      _cache[key] = fetchedData;
      monthlyData = fetchedData;
    }

    _calculateStats();
    
    isLoading = false;
    notifyListeners();
  }

  void _calculateStats() {
    int present = monthlyData.where((d) => d.status == AttendanceStatus.present).length;
    int absent = monthlyData.where((d) => d.status == AttendanceStatus.absent).length;
    int late = monthlyData.where((d) => d.status == AttendanceStatus.late).length;
    
    // Weekends count nahi hote usually stats mein
    int totalWorkingDays = monthlyData.where((d) => d.status != AttendanceStatus.weekend && d.status != AttendanceStatus.holiday).length; 
    
    // Total days in month (including today/past only? For now consider total working days fetched)
    // Professional Tip: Don't count future dates in percentage.
    
    stats = AttendanceStats(
      totalDays: totalWorkingDays,
      presentDays: present,
      absentDays: absent,
      lateDays: late,
    );
  }

  // Helper to simulate Backend Response for a specific month
  List<AttendanceDay> _generateMockDataForMonth(DateTime month) {
    List<AttendanceDay> days = [];
    int daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    
    for (int i = 1; i <= daysInMonth; i++) {
      DateTime date = DateTime(month.year, month.month, i);
      
      // Don't generate status for future dates
      if (date.isAfter(DateTime.now())) break;

      AttendanceStatus status;
      String? remarks;

      if (date.weekday == 7) {
        status = AttendanceStatus.weekend;
      } else if (i % 15 == 0) {
        status = AttendanceStatus.absent;
        remarks = "Sick Leave";
      } else if (i % 10 == 0) {
        status = AttendanceStatus.late;
        remarks = "Bus Delay";
      } else if (i % 20 == 0) {
        status = AttendanceStatus.holiday;
        remarks = "Public Holiday";
      } else {
        status = AttendanceStatus.present;
      }

      days.add(AttendanceDay(date: date, status: status, remarks: remarks));
    }
    return days;
  }
}
