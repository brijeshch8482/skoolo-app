import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../data/students_remote_data_source.dart';
import 'student_model.dart';

class StudentsRepository {
  final StudentsRemoteDataSource _remote =
  StudentsRemoteDataSource();

  Future<Student> getMyStudent() async {
    final result = await _remote.fetchMyStudent();

    // 🔥 HANDLE BOTH CASES
    final Map<String, dynamic> studentJson =
    result.containsKey('data')
        ? result['data']
        : result;

    return Student.fromJson(studentJson);
  }




}
