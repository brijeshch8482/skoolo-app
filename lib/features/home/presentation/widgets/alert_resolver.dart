import 'package:flutter/material.dart';

import '../../../../routes/app_router.dart';
import '../../../../routes/route_names.dart';
import '../../models/alert_type.dart';

class AlertResolver {
  static IconData icon(AlertType type) {
    switch (type) {
      case AlertType.fee_due:
        return Icons.currency_rupee;
      case AlertType.exam:
        return Icons.assignment;
      case AlertType.attendance:
        return Icons.calendar_today;
      case AlertType.announcement:
        return Icons.campaign;
      default:
        return Icons.notifications;
    }
  }

  static Color color(AlertType type) {
    switch (type) {
      case AlertType.fee_due:
        return Colors.orange;
      case AlertType.exam:
        return Colors.indigo;
      case AlertType.attendance:
        return Colors.green;
      case AlertType.announcement:
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  static String actionText(AlertType type) {
    switch (type) {
      case AlertType.fee_due:
        return "Pay Now";
      case AlertType.exam:
        return "View";
      case AlertType.attendance:
        return "Check";
      default:
        return "Open";
    }
  }

  static VoidCallback onAction(AlertType type, Map<String, dynamic> meta) {
    switch (type) {
      case AlertType.fee_due:
        return () {
          // AppRouter.push(
          //   RouteNames.feePayment,
          //   args: meta,
          // );
        };

      case AlertType.exam:
        return () {
          // AppRouter.push(
          //   RouteNames.examDetails,
          //   args: meta,
          // );
        };

      default:
        return () {};
    }
  }
}
