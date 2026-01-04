enum AttendanceStatus { present, absent, late, holiday, weekend }

class AttendanceDay {
  final DateTime date;
  final AttendanceStatus status;
  final String? remarks; // e.g., "Sick Leave", "National Holiday"

  AttendanceDay({
    required this.date,
    required this.status,
    this.remarks,
  });

  factory AttendanceDay.fromJson(Map<String, dynamic> json) {
    return AttendanceDay(
      date: DateTime.parse(json['date']),
      status: _parseStatus(json['status']),
      remarks: json['remarks'],
    );
  }

  static AttendanceStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'present': return AttendanceStatus.present;
      case 'absent': return AttendanceStatus.absent;
      case 'late': return AttendanceStatus.late;
      case 'holiday': return AttendanceStatus.holiday;
      default: return AttendanceStatus.weekend;
    }
  }
}

class AttendanceStats {
  final int totalDays;
  final int presentDays;
  final int absentDays;
  final int lateDays;
  
  double get percentage => totalDays == 0 ? 0.0 : (presentDays / totalDays) * 100;

  AttendanceStats({
    required this.totalDays,
    required this.presentDays,
    required this.absentDays,
    required this.lateDays,
  });
}
