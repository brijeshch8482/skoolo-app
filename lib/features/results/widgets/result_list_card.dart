import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/result_model.dart';

class ResultListCard extends StatelessWidget {
  final ExamResultModel result;

  const ResultListCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300, width: 0.5), // 🔥 Change: Border instead of Shadow
        // boxShadow: [ ... removed ... ], 
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getGradeColor(result.overallGrade).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Text(
              result.overallGrade,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: _getGradeColor(result.overallGrade),
              ),
            ),
          ),
          title: Text(
            result.examName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                DateFormat("MMM dd, yyyy").format(result.date),
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                "Total: ${result.totalPercentage}%",
                style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: [
                  const Divider(),
                  ...result.subjects.map((subject) => _buildSubjectRow(subject)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectRow(SubjectResult subject) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject.subject,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                Text(
                  subject.remarks,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "${subject.marksObtained.toInt()}/${subject.maxMarks.toInt()}",
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              subject.grade,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _getGradeColor(subject.grade),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(String grade) {
    if (grade.startsWith("A")) return Colors.green;
    if (grade.startsWith("B")) return Colors.blue;
    if (grade.startsWith("C")) return Colors.orange;
    if (grade.startsWith("D")) return Colors.amber;
    return Colors.red;
  }
}
