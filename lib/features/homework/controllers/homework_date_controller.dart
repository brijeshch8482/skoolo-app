import 'package:flutter/material.dart';

class HomeworkDateController extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  bool get isToday =>
      _isSameDay(_selectedDate, DateTime.now());

  void selectDate(DateTime date) {
    if (date.isAfter(DateTime.now())) return; // 🚫 future block
    _selectedDate = date;
    notifyListeners();
  }

  void previousDay() {
    _selectedDate = _selectedDate.subtract(const Duration(days: 1));
    notifyListeners();
  }

  void nextDay() {
    final next = _selectedDate.add(const Duration(days: 1));
    if (next.isAfter(DateTime.now())) return;
    _selectedDate = next;
    notifyListeners();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }
}
