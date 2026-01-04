import 'package:flutter/cupertino.dart';

import '../domain/student_model.dart';
import '../domain/students_repository.dart';

class StudentPresenter extends ChangeNotifier {
  final StudentsRepository _repository = StudentsRepository();

  bool isLoading = false;
  Student? student;
  String? error;

  Future<void> loadStudent() async {
    debugPrint('👤 loadStudent START');

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      debugPrint('📡 Calling repository...');
      student = await _repository.getMyStudent();
      debugPrint('🎯 Parsed student name: ${student?.firstName}');
    } catch (e) {
      error = e.toString();
      debugPrint('❌ StudentPresenter error: $error');
    }

    isLoading = false;
    notifyListeners();
  }

}
