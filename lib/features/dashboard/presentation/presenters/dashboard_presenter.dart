import 'package:flutter/material.dart';

import '../../../home/models/alert_type.dart';
import '../../../home/models/home_alert.dart';
import '../../../students/presentation/students_presenter.dart';

class DashboardPresenter extends ChangeNotifier {
  final StudentPresenter studentPresenter = StudentPresenter();

  bool isLoading = false;
  String? error;

  /// 🔔 ALERTS (SINGLE SOURCE)
  List<HomeAlert> _alerts = [];

  /// 👉 HOME = TOP 3 (priority based)
  List<HomeAlert> get homeAlerts {
    final sorted = [..._alerts];
    sorted.sort((a, b) => b.priority.compareTo(a.priority));
    return sorted.take(3).toList();
  }

  /// 👉 VIEW ALL
  List<HomeAlert> get allAlerts {
    final sorted = [..._alerts];
    sorted.sort((a, b) => b.priority.compareTo(a.priority));
    return sorted;
  }

  Future<void> loadDashboard() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      /// 👤 STUDENT
      await studentPresenter.loadStudent();

      /// 🔔 ALERTS (TEMP MOCK → later API)
      _alerts = _loadMockAlerts();

    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  /// 🔧 TEMP (jab tak backend ready nahi)
  List<HomeAlert> _loadMockAlerts() {
    return [
      HomeAlert(
        id: "1",
        type: AlertType.fee_due,
        title: "Fees Due",
        subtitle: "₹4,500 • April pending",
        meta: {
          "feeId": "fee_12",
          "studentId": "stu_1",
        },
        priority: 3,
      ),
      HomeAlert(
        id: "2",
        type: AlertType.exam,
        title: "Exam Alert",
        subtitle: "Hindi test scheduled",
        meta: {
          "examId": "exam_22",
        },
        priority: 2,
      ),
      HomeAlert(
        id: "3",
        type: AlertType.announcement,
        title: "Holiday Notice",
        subtitle: "School closed tomorrow",
        meta: {},
        priority: 1,
      ),
      HomeAlert(
        id: "4",
        type: AlertType.general,
        title: "Profile Update",
        subtitle: "Please update student details",
        meta: {},
        priority: 0,
      ),
    ];
  }
}
