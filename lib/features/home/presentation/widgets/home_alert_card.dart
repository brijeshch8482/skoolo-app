import 'package:flutter/material.dart';
import '../../models/alert_type.dart';
import '../../models/home_alert.dart';
import 'alert_config.dart';

class HomeAlertCard extends StatelessWidget {
  final HomeAlert alert;

  const HomeAlertCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final config = AlertConfig.from(alert.type);

    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          /// ICON
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: config.color.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(config.icon, color: config.color),
          ),

          const SizedBox(width: 12),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  alert.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          /// ACTION
          TextButton(
            onPressed: () {
              _handleAction(context, alert);
            },
            child: Text(
              config.actionText,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          )
        ],
      ),
    );
  }

  void _handleAction(BuildContext context, HomeAlert alert) {
    switch (alert.type) {
      case AlertType.fee_due:
      // AppRouter.push(RouteNames.feePayment, args: alert.meta);
        break;
      case AlertType.exam:
      // AppRouter.push(RouteNames.examDetails, args: alert.meta);
        break;
      default:
        break;
    }
  }
}
