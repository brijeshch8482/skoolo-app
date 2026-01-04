import 'package:flutter/cupertino.dart';

import '../../models/alert_type.dart';
import '../../models/home_alert.dart';

class DashboardPresenter extends ChangeNotifier {
  List<HomeAlert> _alerts = [];

  List<HomeAlert> get homeAlerts {
    final sorted = [..._alerts];
    sorted.sort((a, b) => b.priority.compareTo(a.priority));
    return sorted.take(3).toList(); // 🔥 HOME = MAX 3
  }

  List<HomeAlert> get allAlerts {
    final sorted = [..._alerts];
    sorted.sort((a, b) => b.priority.compareTo(a.priority));
    return sorted;
  }

  Future<void> loadDashboard() async {
    _alerts = [
      HomeAlert(
        id: "1",
        type: AlertType.fee_due,
        title: "Fees Due",
        subtitle: "₹4,500 • April pending",
        meta: {"feeId": "fee_12"},
        priority: 3,
      ),
      HomeAlert(
        id: "2",
        type: AlertType.exam,
        title: "Exam Alert",
        subtitle: "Hindi test scheduled",
        meta: {"examId": "ex_21"},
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
    ];

    notifyListeners();
  }
}
