class TimetableEntry {
  final String subject;
  final String startTime;
  final String endTime;
  final String? teacher;
  final String? room;
  final String type; // 'CLASS', 'BREAK', 'LAB'

  TimetableEntry({
    required this.subject,
    required this.startTime,
    required this.endTime,
    this.teacher,
    this.room,
    this.type = 'CLASS',
  });

  // Factory method to create object from JSON (API ready)
  factory TimetableEntry.fromJson(Map<String, dynamic> json) {
    return TimetableEntry(
      subject: json['subject'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      teacher: json['teacher'],
      room: json['room'],
      type: json['type'] ?? 'CLASS',
    );
  }

  // Getter to display full time range
  String get timeRange => "$startTime - $endTime";
}
