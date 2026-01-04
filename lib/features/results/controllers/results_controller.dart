import 'package:flutter/material.dart';
import '../models/result_model.dart';

class ResultsController extends ChangeNotifier {
  bool isLoading = false;
  List<ExamResultModel> results = [];
  final List<String> tabs = ["Overview", "Details"];

  // Mock Data
  final List<Map<String, dynamic>> _mockData = [
    {
      "id": "1",
      "examName": "Mid Term Examination",
      "date": "2023-10-15",
      "totalPercentage": 88.5,
      "overallGrade": "A",
      "isPublished": true,
      "subjects": [
        {"subject": "Mathematics", "marksObtained": 95, "maxMarks": 100, "grade": "A+", "remarks": "Excellent"},
        {"subject": "Science", "marksObtained": 85, "maxMarks": 100, "grade": "A", "remarks": "Good"},
        {"subject": "English", "marksObtained": 82, "maxMarks": 100, "grade": "A", "remarks": "Keep it up"},
        {"subject": "Social Studies", "marksObtained": 92, "maxMarks": 100, "grade": "A+", "remarks": "Very Good"},
      ]
    },
    {
      "id": "2",
      "examName": "Unit Test 1",
      "date": "2023-08-15",
      "totalPercentage": 92.0,
      "overallGrade": "A+",
      "isPublished": true,
      "subjects": [
        {"subject": "History", "marksObtained": 48, "maxMarks": 50, "grade": "A+", "remarks": "Excellent"},
        {"subject": "Geography", "marksObtained": 44, "maxMarks": 50, "grade": "A", "remarks": "Good"},
      ]
    },
     {
      "id": "3",
      "examName": "Final Examination",
      "date": "2024-03-20",
      "totalPercentage": 0.0,
      "overallGrade": "-",
      "isPublished": false, // Not published yet
      "subjects": []
    }
  ];

  Future<void> loadResults() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    results = _mockData.map((e) => ExamResultModel.fromJson(e)).toList();

    isLoading = false;
    notifyListeners();
  }
}
