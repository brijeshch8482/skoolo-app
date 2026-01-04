import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class ExamsController extends ChangeNotifier {
  bool isLoading = false;
  List<ExamModel> upcomingExams = [];
  List<ExamModel> pastExams = [];
  
  final List<String> tabs = ["Upcoming", "Past"];

  // Mock API Data
  final List<Map<String, dynamic>> _mockData = [
    // --- UPCOMING EXAMS ---
    // Final Exams
    {
      "id": "1",
      "subject": "Mathematics",
      "date": "2024-05-20",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Algebra, Trigonometry, Geometry, Statistics",
      "venue": "Hall A",
      "type": "Final Exam",
      "maxMarks": 100
    },
    {
      "id": "2",
      "subject": "Science",
      "date": "2024-05-22",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Physics: Motion, Light; Chemistry: Acids, Carbon; Bio: Life Processes",
      "venue": "Hall B",
      "type": "Final Exam",
      "maxMarks": 100
    },
    {
      "id": "3",
      "subject": "English",
      "date": "2024-05-24",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Prose, Poetry, Grammar, Writing Skills",
      "venue": "Class 10-A",
      "type": "Final Exam",
      "maxMarks": 80
    },
    {
      "id": "4",
      "subject": "Social Studies",
      "date": "2024-05-26",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "History, Civics, Geography, Economics - Full Syllabus",
      "venue": "Hall C",
      "type": "Final Exam",
      "maxMarks": 100
    },
    
    // Upcoming Unit Test
    {
      "id": "5",
      "subject": "Computer Science",
      "date": "2024-06-05",
      "time": "10:00 AM - 11:30 AM",
      "syllabus": "Python Basics, Loops, Functions",
      "venue": "Computer Lab",
      "type": "Unit Test 2",
      "maxMarks": 50
    },

    // --- PAST EXAMS ---
    // Past Mid Terms
    {
      "id": "6",
      "subject": "Mathematics",
      "date": "2023-10-10",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Algebra, Arithmetic Progression",
      "venue": "Hall A",
      "type": "Mid Term",
      "maxMarks": 100
    },
    {
      "id": "7",
      "subject": "Science",
      "date": "2023-10-12",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Physics: Electricity; Chemistry: Metals",
      "venue": "Hall B",
      "type": "Mid Term",
      "maxMarks": 100
    },
    {
      "id": "8",
      "subject": "English",
      "date": "2023-10-14",
      "time": "09:00 AM - 12:00 PM",
      "syllabus": "Grammar, Reading Comprehension",
      "venue": "Class 10-A",
      "type": "Mid Term",
      "maxMarks": 80
    },

    // Past Unit Test 1
    {
      "id": "9",
      "subject": "History",
      "date": "2023-08-10",
      "time": "10:00 AM - 11:30 AM",
      "syllabus": "World War I, Indian Freedom Struggle",
      "venue": "Class 10-A",
      "type": "Unit Test 1",
      "maxMarks": 50
    },
    {
      "id": "10",
      "subject": "Geography",
      "date": "2023-08-12",
      "time": "10:00 AM - 11:30 AM",
      "syllabus": "Resources and Development",
      "venue": "Class 10-A",
      "type": "Unit Test 1",
      "maxMarks": 50
    },

    // Past Class Tests
    {
      "id": "11",
      "subject": "Physics Surprise Test",
      "date": "2023-07-20",
      "time": "08:00 AM - 09:00 AM",
      "syllabus": "Ohm's Law",
      "venue": "Class 10-A",
      "type": "Class Test",
      "maxMarks": 20
    },
     {
      "id": "12",
      "subject": "Maths Quiz",
      "date": "2023-07-25",
      "time": "08:00 AM - 09:00 AM",
      "syllabus": "Polynomials",
      "venue": "Class 10-A",
      "type": "Class Test",
      "maxMarks": 20
    },
  ];

  Future<void> loadExams() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate API

    final allExams = _mockData.map((e) => ExamModel.fromJson(e)).toList();
    
    // For demo purposes, we can hardcode 'now' to show some data as upcoming and some as past
    // Or we can just rely on the dates in the mock data.
    // Let's assume 'now' is April 2024 for this demo data to make sense
    // But since the system time is real, I will adjust logic to ensure we see data.
    // Actually, let's just use the real DateTime.now() but I'll ensure mock dates are relevant.
    // Since I put 2024 dates for upcoming and 2023 for past, real logic works fine if today is in 2024.
    
    // *If today is AFTER May 2024, adjust the mock dates in your mind or here*
    // To make it safe for viewing at any time, I'll dynamically set dates relative to today.
    
    final now = DateTime.now();
    
    // Re-generating data relative to today so it always looks good
    List<ExamModel> dynamicExams = [];
    
    // Upcoming: Finals (in 10 days)
    dynamicExams.add(ExamModel(id: "1", subject: "Mathematics", date: now.add(const Duration(days: 10)), time: "09:00 - 12:00", syllabus: "Full Syllabus", venue: "Hall A", type: "Final Exam", maxMarks: 100));
    dynamicExams.add(ExamModel(id: "2", subject: "Science", date: now.add(const Duration(days: 12)), time: "09:00 - 12:00", syllabus: "Full Syllabus", venue: "Hall B", type: "Final Exam", maxMarks: 100));
    dynamicExams.add(ExamModel(id: "3", subject: "English", date: now.add(const Duration(days: 14)), time: "09:00 - 12:00", syllabus: "Full Syllabus", venue: "Hall C", type: "Final Exam", maxMarks: 80));
    
    // Upcoming: Unit Test (in 2 days)
    dynamicExams.add(ExamModel(id: "4", subject: "Computer", date: now.add(const Duration(days: 2)), time: "10:00 - 11:30", syllabus: "Python Basics", venue: "Lab 1", type: "Unit Test 2", maxMarks: 50));

    // Past: Mid Term (3 months ago)
    dynamicExams.add(ExamModel(id: "5", subject: "Mathematics", date: now.subtract(const Duration(days: 90)), time: "09:00 - 12:00", syllabus: "Half Syllabus", venue: "Hall A", type: "Mid Term", maxMarks: 100));
    dynamicExams.add(ExamModel(id: "6", subject: "Science", date: now.subtract(const Duration(days: 92)), time: "09:00 - 12:00", syllabus: "Half Syllabus", venue: "Hall B", type: "Mid Term", maxMarks: 100));
    dynamicExams.add(ExamModel(id: "7", subject: "English", date: now.subtract(const Duration(days: 94)), time: "09:00 - 12:00", syllabus: "Half Syllabus", venue: "Hall C", type: "Mid Term", maxMarks: 80));

    // Past: Unit Test 1 (6 months ago)
    dynamicExams.add(ExamModel(id: "8", subject: "History", date: now.subtract(const Duration(days: 180)), time: "10:00 - 11:30", syllabus: "Ch 1-3", venue: "Class 10A", type: "Unit Test 1", maxMarks: 50));
    dynamicExams.add(ExamModel(id: "9", subject: "Civics", date: now.subtract(const Duration(days: 182)), time: "10:00 - 11:30", syllabus: "Ch 1-2", venue: "Class 10A", type: "Unit Test 1", maxMarks: 50));

    // Past: Class Test (1 week ago)
    dynamicExams.add(ExamModel(id: "10", subject: "Maths Quiz", date: now.subtract(const Duration(days: 7)), time: "08:00 - 09:00", syllabus: "Algebra", venue: "Class 10A", type: "Class Test", maxMarks: 20));


    upcomingExams = dynamicExams.where((e) => e.date.isAfter(now) || e.date.isAtSameMomentAs(now)).toList();
    pastExams = dynamicExams.where((e) => e.date.isBefore(now)).toList();

    // Sort upcoming by closest date
    upcomingExams.sort((a, b) => a.date.compareTo(b.date));
    
    // Sort past by most recent
    pastExams.sort((a, b) => b.date.compareTo(a.date));

    isLoading = false;
    notifyListeners();
  }
}
