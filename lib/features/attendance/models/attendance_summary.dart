class AttendanceSummary {
  final int present;
  final int absent;
  final int leave;
  final int percentage;

  AttendanceSummary({
    required this.present,
    required this.absent,
    required this.leave,
    required this.percentage,
  });

  factory AttendanceSummary.fromJson(Map<String, dynamic> json) {
    return AttendanceSummary(
      present: json['present'],
      absent: json['absent'],
      leave: json['leave'],
      percentage: json['percentage'],
    );
  }
}
