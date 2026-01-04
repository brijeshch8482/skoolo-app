import 'package:flutter/material.dart';

import '../../models/home_alert.dart';
import 'home_alert_card.dart';

class HomeAlertsSection extends StatelessWidget {
  final List<HomeAlert> alerts;

  const HomeAlertsSection({
    super.key,
    required this.alerts,
  });

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 0, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              const Text(
                "Alerts",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 6),
              _dot(Colors.orange),
              _dot(Colors.blue),
              _dot(Colors.grey),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text("View All"),
              )
            ],
          ),

          const SizedBox(height: 6),

          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: alerts.length,
              itemBuilder: (_, i) =>
                  HomeAlertCard(alert: alerts[i]),
            ),
          ),
        ],
      ),
    );
  }
  Widget _dot(Color c) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 2),
    width: 6,
    height: 6,
    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
  );
}
