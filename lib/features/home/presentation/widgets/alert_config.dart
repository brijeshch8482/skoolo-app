import 'package:flutter/material.dart';

import '../../models/alert_type.dart';

class AlertConfig {
  final IconData icon;
  final Color color;
  final String actionText;

  const AlertConfig({
    required this.icon,
    required this.color,
    required this.actionText,
  });

  static AlertConfig from(AlertType type) {
    switch (type) {
      case AlertType.fee_due:
        return const AlertConfig(
          icon: Icons.currency_rupee,
          color: Colors.orange,
          actionText: "Pay Now",
        );

      case AlertType.exam:
        return const AlertConfig(
          icon: Icons.assignment,
          color: Colors.indigo,
          actionText: "View",
        );

      case AlertType.attendance:
        return const AlertConfig(
          icon: Icons.calendar_today,
          color: Colors.green,
          actionText: "Check",
        );

      case AlertType.announcement:
        return const AlertConfig(
          icon: Icons.campaign,
          color: Colors.blue,
          actionText: "Open",
        );

      default:
        return const AlertConfig(
          icon: Icons.notifications,
          color: Colors.grey,
          actionText: "Open",
        );
    }
  }
}
