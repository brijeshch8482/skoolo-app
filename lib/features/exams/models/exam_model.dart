class ExamModel {
  final String id;
  final String subject;
  final DateTime date;
  final String time;
  final String syllabus;
  final String venue;
  final String type; // e.g., "Mid Term", "Final", "Class Test"
  final int maxMarks;

  ExamModel({
    required this.id,
    required this.subject,
    required this.date,
    required this.time,
    required this.syllabus,
    required this.venue,
    required this.type,
    required this.maxMarks,
  });

  // Factory for API/JSON parsing
  factory ExamModel.fromJson(Map<String, dynamic> json) {
    return ExamModel(
      id: json['id'] ?? '',
      subject: json['subject'] ?? '',
      date: DateTime.parse(json['date']),
      time: json['time'] ?? '',
      syllabus: json['syllabus'] ?? '',
      venue: json['venue'] ?? '',
      type: json['type'] ?? 'Exam',
      maxMarks: json['maxMarks'] ?? 0,
    );
  }
}
