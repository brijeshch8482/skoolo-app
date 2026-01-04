import 'package:flutter/material.dart';
import '../models/timetable_model.dart';

class TimetableController extends ChangeNotifier {
  bool isLoading = false;
  Map<String, List<TimetableEntry>> timetable = {};

  // Define days in Controller
  final List<String> days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

  // Mock JSON Data (Simulating API Response)
  final Map<String, dynamic> _mockApiResponse = {
    "Mon": [
      {"subject": "Mathematics", "startTime": "08:30", "endTime": "09:15", "teacher": "Mr. Sharma", "room": "Class 10-A", "type": "CLASS"},
      {"subject": "English", "startTime": "09:15", "endTime": "10:00", "teacher": "Mrs. Davis", "room": "Class 10-A", "type": "CLASS"},
      {"subject": "Break", "startTime": "10:00", "endTime": "10:15", "type": "BREAK"},
      {"subject": "Science", "startTime": "10:15", "endTime": "11:00", "teacher": "Mr. Gupta", "room": "Lab 2", "type": "CLASS"},
      {"subject": "Hindi", "startTime": "11:00", "endTime": "12:00", "teacher": "Mr. Gupta", "room": "Lab 2", "type": "CLASS"},
      {"subject": "Art", "startTime": "12:15", "endTime": "01:00", "teacher": "Mr. Gupta", "room": "Lab 2", "type": "CLASS"},
      {"subject": "Play", "startTime": "01:15", "endTime": "02:00", "teacher": "Mr. Gupta", "room": "Lab 2", "type": "CLASS"},
    ],
    "Tue": [
      {"subject": "Physics", "startTime": "08:30", "endTime": "09:15", "teacher": "Mr. Verma", "room": "Lab 1", "type": "CLASS"},
      {"subject": "Chemistry", "startTime": "09:15", "endTime": "10:00", "teacher": "Ms. Iyer", "room": "Lab 2", "type": "CLASS"},
      {"subject": "Break", "startTime": "10:00", "endTime": "10:15", "type": "BREAK"},
    ],
    "Wed": [],
    "Thu": [],
    "Fri": [],
    "Sat": [],
  };

  Future<void> loadTimetable() async {
    isLoading = true;
    notifyListeners();

    // Simulate Network Delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Parsing JSON to Model
    timetable = _mockApiResponse.map((day, list) {
      final entries = (list as List)
          .map((e) => TimetableEntry.fromJson(e))
          .toList();
      return MapEntry(day, entries);
    });

    isLoading = false;
    notifyListeners();
  }
}
