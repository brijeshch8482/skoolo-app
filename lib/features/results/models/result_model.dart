class SubjectResult {
  final String subject;
  final double marksObtained;
  final double maxMarks;
  final String grade;
  final String remarks;

  SubjectResult({
    required this.subject,
    required this.marksObtained,
    required this.maxMarks,
    required this.grade,
    required this.remarks,
  });

  factory SubjectResult.fromJson(Map<String, dynamic> json) {
    return SubjectResult(
      subject: json['subject'] ?? '',
      marksObtained: (json['marksObtained'] ?? 0).toDouble(),
      maxMarks: (json['maxMarks'] ?? 100).toDouble(),
      grade: json['grade'] ?? '-',
      remarks: json['remarks'] ?? '',
    );
  }
}

class ExamResultModel {
  final String id;
  final String examName;
  final DateTime date;
  final List<SubjectResult> subjects;
  final double totalPercentage;
  final String overallGrade;
  final bool isPublished;

  ExamResultModel({
    required this.id,
    required this.examName,
    required this.date,
    required this.subjects,
    required this.totalPercentage,
    required this.overallGrade,
    required this.isPublished,
  });

  factory ExamResultModel.fromJson(Map<String, dynamic> json) {
    var list = json['subjects'] as List;
    List<SubjectResult> subjectList = list.map((i) => SubjectResult.fromJson(i)).toList();

    return ExamResultModel(
      id: json['id'],
      examName: json['examName'],
      date: DateTime.parse(json['date']),
      subjects: subjectList,
      totalPercentage: (json['totalPercentage'] ?? 0).toDouble(),
      overallGrade: json['overallGrade'] ?? '-',
      isPublished: json['isPublished'] ?? false,
    );
  }
}
