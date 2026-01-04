Future<Map<String, dynamic>> fetchAttendance(String month) async {
  await Future.delayed(const Duration(milliseconds: 400));

  return {
    "summary": {
      "percentage": 94,
      "present": 22,
      "absent": 2,
      "leave": 1
    },
    "attendance": [
      {"date": "$month-01", "status": "present"},
      {"date": "$month-02", "status": "present"},
      {"date": "$month-05", "status": "present"},
      {"date": "$month-10", "status": "absent"},
      {"date": "$month-15", "status": "leave"},
      {"date": "$month-24", "status": "present"}
    ]
  };
}
